# Streams

A stream moves a body one piece at a time, so a large download or upload is
never stored as a complete body. Each level streams in both directions.

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

## Reading a response as it arrives

**At the high level,** `call-with-response-port` makes the call. It passes
your procedure the response and a binary input port over the body of the
response:

```scheme example=examples/stream-download.sps
    (call-with-response-port session 'get (string-append base "/pattern/1000000")
      (lambda (response port)
        (display (http-response-status response))
        (newline)
        (let loop ((count 0) (ok #t))
          (let ((piece (get-bytevector-some port)))
            (if (eof-object? piece)
                (begin
                  (display count)
                  (display (if ok " bytes, pattern ok" " bytes, pattern bad"))
                  (newline))
                (loop (+ count (bytevector-length piece))
                      (and ok (pattern? piece count))))))))))
```

- **The response is the head of the response:** status, headers, URL and
  history. The body and the timings of this response are `#f`, and
  `http-response-text` refuses this response. Read the port.
- **The values of your procedure are the values of the call.** When your
  procedure returns or escapes, the port is closed and the transfer is
  cancelled. An expiry of a Chez engine during the call is an escape too.
  After the Chez engine is resumed, the reads of the port raise that cancel
  first, and then the Chez error for a closed port.
- **`timeout-ms` bounds the complete call, including your reading,** as
  `http.Client.Timeout` of Go does. A reader that is slower than the bound
  gets `&http-timeout`. If you read slowly by design, pass a longer bound,
  or `#f`.
- **`stream-buffer` sets how many bytes are stored,** 64 KiB by default. A
  full buffer pauses the transfer.
- **Redirects and retries are decided when the head of each response
  arrives,** which is its status line and headers. The response of a
  redirect or of a retry is read completely into the history. The exception
  is a response whose request sent a body. That response is cut off when its
  head arrives, and the body and the timings of its history entry are `#f`.
- **When a retry runs out of time** and has sent nothing, your procedure
  receives the response that was retried, with a port over its body, which
  was already read. If that response was cut off at its head, the call
  raises `&http-timeout` instead.

**At the low level,** the `stream-buffer` key of a request, a size in bytes,
makes the token return the body in pieces:

```scheme fragment
(define token
  (curl-submit engine (make-curl-request "https://example.com/big" 'stream-buffer 65536)))

(when (curl-token-head-wait token 10000)     ; the final head came, or the end
  (let ((head (curl-token-head token)))      ; #f when the transfer failed first
    (when head (display (curl-head-status head)))))

(let loop ()
  (let ((piece (curl-token-next-piece token 10000)))
    (when (bytevector? piece)                ; the eof object at the end, #f at the bound
      (loop))))

(curl-token-outcome token)                   ; the response, its body #f, or the failure
```

- **A 1xx head and the `CONNECT` head of a proxy are skipped:** the head is
  the final head.
- **Each wait returns its result as data** and never raises the failure of
  the transfer: the outcome contains the failure.
- **`curl-token-body-port`** reads the pieces through a binary input port,
  which is made one time per token. At the end, the port returns the eof
  object. For a failure, the port raises the failure, on every read.

**The rules that both levels share:**

- **A full buffer pauses the transfer,** and reading resumes it. Over
  HTTP/1.1 the server then waits too. Over HTTP/2, a paused stream that
  shares its connection with a busy stream keeps receiving into the memory
  of libcurl, up to the window of the stream. For the cases where no stream
  shares a connection, see
  [Choosing the HTTP version](http-version.md#connections).
- **The timeout runs while you are not reading.**
- **Read with `get-bytevector-some` or `get-u8`.** When the transfer fails,
  the read raises the failure, and so does every later read. A
  `get-bytevector-n`, `-n!` or `-all` call then loses the bytes that it had
  read.
- **The port belongs to one thread.** Read and close the port on the thread
  that made it, which at the high level is the thread of the call. Another
  thread that tries is refused: the read or the close raises
  `&curl-wrong-thread` at the low level, and an assertion violation from
  `call-with-response-port` at the high level. The one exception is bytes that the port had already buffered:
  a read on any thread takes those bytes. Therefore keep all reads on the
  one thread.
- **Closing the port cancels the transfer.** A low-level port that you never
  close leaves its transfer paused until the timeout of the transfer, or
  until its engine stops.
- **One response per transfer.** A stream is refused together with an
  `Expect` header that contains `100-continue`, with reason
  `stream-with-rounds`: the 417 for that header would make libcurl send the
  request twice. A stream is also refused together with Digest credentials,
  with reason `digest-with-stream`. A resend by libcurl after a dead
  connection can still make a second request, which brings only one head.

## Sending a body as it is produced

**At the high level,** the `body` of a call may be a producer: a procedure
of no arguments that returns the next bytes, or the eof object at the end.
`body-length` sends the length of the body. Without `body-length`, the body
is sent chunked over HTTP/1.1, and as plain DATA frames over HTTP/2.

```scheme fragment
(call-with-http-session
 (lambda (s)
   (call-with-port (open-file-input-port "big.bin")
     (lambda (file)
       (http-put s "https://example.com/big.bin"
                 'body (lambda () (get-bytevector-some file))   ; the eof object ends it
                 'timeout-ms 60000)))))
```

- **The producer runs on your thread,** only after libcurl asks for the
  body, and never after the producer returned the eof object. The producer
  returns a bytevector of one byte or more, or the eof object. Any other
  value raises an assertion violation.
- **The length is checked.** A body shorter than `body-length` fails the
  transfer with reason `body-length-mismatch`. A piece past `body-length`
  raises that reason as `&http-request-error`, before any byte of the piece
  is sent.
- **The body is sent at most one time.** After libcurl has asked for the
  body, no retry is made for the call, and a redirect that would resend the
  body raises with reason `body-not-replayable`.
- **The call raises exactly what the producer raised,** after the transfer
  is cancelled.
- **Through `call-with-response-port`, the port feeds the producer while you
  read.** A server that responds while the body arrives therefore gets the
  remaining body. The port feeds the producer only when no bytes are
  waiting. A server that sends faster than you read therefore delays the
  upload, and a procedure that never reads and never returns stops the
  upload. A raise of the producer inside a read of the port is permanent:
  every later read raises it. A producer that reads its own port is refused.
- **A request group accepts no producer:** `go` and `http-parallel` refuse a
  producer with reason `stream-in-group`.

**At the low level,** `body 'stream` on a request makes the token take the
body from your puts, into a buffer of 64 KiB. `body-length` sends the length
of the body. `#f` sends the body chunked over HTTP/1.1, and as plain DATA
frames over HTTP/2. A `body-length` together with a body that does not
stream is refused with reason `body-length-without-stream`.

```scheme example=examples/stream-upload.sps
(define token
  (curl-submit engine
               (make-curl-request (string-append base "/sink?key=example-upload")
                                  'method 'put 'body 'stream 'body-length size
                                  'timeout-ms 10000)))

;; Each put waits while the buffer of the token is full. The end marks the
;; body as complete.
(let loop ((at 0))
  (when (< at size)
    (let ((count (min 65536 (- size at))))
      (curl-token-put-piece! token (piece at count))
      (loop (+ at count)))))
(curl-token-end-body! token)
```

- **A put waits while the buffer is full.** Pass a bound, in milliseconds,
  and the put returns `#f` when the bound passes. `curl-token-room-wait`
  returns `#t` after libcurl has asked for the body and the buffer has room.
- **`done` means that the transfer has ended.** A put that returns `done`
  accepted nothing, and `curl-token-outcome` reports how the transfer ended.
- **The length is checked.** An end before `body-length`, or a piece past
  `body-length`, fails the transfer with reason `body-length-mismatch`. The
  put past `body-length` also raises.
- **`curl-token-body-count`** returns the number of bytes that your puts
  committed to the buffer, not the number that reached the server.

**The rules that both levels share:**

- **The body is sent at most one time, on a new connection.** A piece that
  was passed to libcurl cannot be sent again. A resend that libcurl wants
  after that, for a dead connection or a refused HTTP/2 stream, therefore
  fails the transfer with reason `body-not-replayable`. The upload never
  reuses a pooled connection: each upload opens a connection, and over TLS
  makes a handshake. After the upload ends, a later transfer may reuse that
  connection.
- **The timeout runs while you are not putting.**
- **An early response ends the upload.** A server may respond, for example
  with a 413, before the body is sent. Every later put then returns `done`.
  Three things vary by libcurl: when the transfer ends, whether libcurl
  still asks for the remaining body, and whether an early 200 can end the
  transfer as a success with the body cut. A server that must have the
  complete body should state that in its response.
- **Over HTTP/2, a transfer that streams in both directions sends only while
  you read** the pieces of the response. Otherwise the upload stops at the
  window of the peer.
- **Over HTTP/2, pass a `timeout-ms`.** On some libcurl versions, a response
  that arrives before the body is completely sent never ends the transfer.

[What varies by libcurl](libcurl-versions.md#streams) lists each of these by
version.
