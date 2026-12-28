# The high level: `(http-client)`

A session owns one engine, and the defaults that its calls share. A call
takes its session as the first argument, blocks its thread until the
response arrives, and returns the response whatever the status: a status is
data.

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

```scheme example=examples/quick-start.sps
(call-with-http-session
 (lambda (session)
   (let ((response (http-get session (string-append base "/status/200"))))
     (display (http-response-status response))
     (newline)
     (display (http-response-text response)))))
```

## Sessions

- **`call-with-http-session KEY VALUE ... PROC`** makes a session, calls
  PROC with the session, and closes the session when PROC returns or
  escapes.
- **`make-http-session KEY VALUE ...`** makes a session that lives until
  `http-session-close`. The close stops the engine of the session: each call
  in flight ends as stopped, and a later call raises `&curl-engine-error`.
  The close does not wait for calls to finish. A second close returns.
- **There is no default session,** and nothing starts a thread that you did
  not ask for: the engine of the session is its one thread. Threads may
  share a session.
- **The keys of a session are checked before its engine is made,** so a
  refusal leaves no engine.
- **A second Ctrl-C, or a timer, that interrupts the close itself** can leave
  the engine running until the process exits. chez-curl does not prevent
  this.

A session accepts the keys of the low level, each as a default for its
calls: `headers`, `user-agent`, `timeout-ms`, `connect-timeout-ms`,
`body-limit`, `ca-file`, `verify`, `proxy`, `proxy-ca-file`, `proxy-verify`,
`http-version` and `credentials` ([Reference](reference.md) describes each
key). A session also accepts four keys of the high level:

| Key | What | Default |
|---|---|---|
| `redirects` | the maximum number of redirects that a call follows; `#f` follows none | 20 |
| `allow-downgrade` | follow a redirect from `https` to `http` | `#f` |
| `retry` | a policy from `make-http-retry`, or `#f` | `#f` |
| `cookies` | keep a cookie jar ([Cookies](cookies.md)) | `#f` |

A value on a call replaces the value on its session. A header on a call
replaces every session header of the same name, in any letter case. A
`User-Agent` header on a call sets no `user-agent`, and `user-agent` on a
call drops the `User-Agent` header of the session
([Headers and JSON](headers-and-json.md)).
[Redirects and retries](redirects-and-retries.md) describes the first three
keys.

## Verbs and responses

`(http-request SESSION METHOD URL KEY VALUE ...)` makes a call. METHOD is one
of `get`, `head`, `post`, `put`, `patch` and `delete`, and URL is an
`http://` or `https://` URL. `http-get`, `http-head`, `http-post`,
`http-put`, `http-patch` and `http-delete` set the method for you.

A response has:

- `http-response-status`, an integer, and `http-response-http-version`;
- `http-response-url`, the URL that its transfer asked for: the URL of the
  call with its params appended, or the URL of a redirect;
- `http-response-headers`, a list of `(NAME . VALUE)` Latin-1 strings, and
  `http-response-header`, the first header of a name, in any letter case, or `#f`;
- `http-response-body`, a bytevector, and `http-response-text`, the body as
  UTF-8: U+FFFD replaces a malformed sequence, a leading byte-order mark is
  dropped, and no charset is read;
- `http-response-timings`, the microseconds of each phase from the start;
- `http-response-history`, the redirects that the call followed, oldest
  first.

## Bodies, forms and params

- **`body`** is a bytevector, sent unchanged; a string, sent as UTF-8, with
  no `Content-Type` added; or a producer, which [streams](streams.md).
- **`form`** is a list of `(NAME . VALUE)` strings, sent as the body,
  encoded as `application/x-www-form-urlencoded`. That `Content-Type` is
  sent unless your headers set one.
- **`params`** is a list of the same kind, encoded in the same way and
  appended to the query of the URL.
- **No body waits for a 100.** libcurl adds `Expect: 100-continue` to a body
  past 1 MiB, and chez-curl removes it. An `Expect` header of yours is sent
  instead.

```scheme example=examples/form-and-params.sps
    ;; params are encoded and appended to the query of the URL.
    (let ((echo (lines (http-response-text
                        (http-get session (string-append base "/echo")
                                  'params '(("q" . "chez scheme") ("page" . "2")))))))
      (display (car echo))
      (newline))
    ;; form is sent as application/x-www-form-urlencoded.
    (let ((echo (lines (http-response-text
                        (http-post session (string-append base "/echo")
                                   'form '(("name" . "Ada Lovelace") ("lang" . "Scheme")))))))
```

```text output=examples/expected/form-and-params.out
GET /echo?q=chez+scheme&page=2 HTTP/1.1
POST /echo HTTP/1.1
Content-Type: application/x-www-form-urlencoded
name=Ada+Lovelace&lang=Scheme
```

A `get` or `head` refuses a `body`, a `form` and a `multipart` body, with
reason `body-not-allowed`. `body` and `form` together are refused with
reason `body-and-form`.

## Multipart

`multipart` sends a `multipart/form-data` body, a list of parts. libcurl
frames the body, and writes its `Content-Type` and boundary.

```scheme example=examples/multipart.sps
           (http-post session (string-append base "/parts?key=example-multipart")
                      'multipart
                      '(("title" "Holiday")
                        ("notes" #vu8(104 105) filename "notes.txt")
                        ("doc" (file "examples/data/hello.txt"))
                        ("blob" #vu8(1 2 3) type "application/x-thing")))))
```

- **A part is `(NAME SOURCE OPTION ...)`.** SOURCE is a string, sent as
  UTF-8; a bytevector; or `(file PATH)`. Each OPTION is `filename STRING` or
  `type STRING`, at most one time each. The filename of a file part is the
  last component of its path, unless you set one. No part streams, nests
  parts, is encoded, or accepts separate headers.
- **The strings of a part are checked.** A name, filename or type that
  contains a control character, U+0000 to U+001F or U+007F, or a name or
  filename that contains `"`, is refused with reason `part-bytes`. An empty
  name, filename or type is refused with reason `part-empty`, and a body with no part with
  reason `multipart-empty`. A refusal reports the part, `(part 2 filename)`,
  never the string.
- **The type of a part** is the `type` that you set. Otherwise libcurl picks
  a type by the last extension of the filename, in any letter case, and
  only for `.gif`, `.jpg`, `.jpeg`, `.png`, `.svg`, `.txt`, `.htm`, `.html`,
  `.pdf` and `.xml`. A file part whose filename has none of those extensions
  takes the type for the extension of its path, or otherwise
  `application/octet-stream`. A data part gets no `Content-Type`. This is
  the same on every libcurl version.
- **A `Content-Type` header together with `multipart`** is refused with
  reason `multipart-content-type`; a `Content-Type` header of the session is
  dropped. `multipart` together with `body` or `form` is refused with reason
  `multipart-beside-body`, and `get` and `head` refuse it.
- **A multipart body is a complete body,** sent one time per request: a
  retry resends it, a 307 or 308 keeps it, a 303 drops it, and a group
  accepts it.

**Files.** A relative path is resolved against the current directory one
time, when the call starts. The bytes of a data part are copied at that
time, so a retry or a redirect sends what the call began with. A file part
is read again by each transfer, so a retry or a redirect sends what the file
contains at that time. Each path must be a regular file, with symbolic links
followed, at three times: when the call starts, at each submit, and when the
engine starts the transfer. Otherwise the path is refused with reason
`part-file`. libcurl reads the file while the body is sent. Therefore:

- **A file that changes after that check is your responsibility.** What
  libcurl then sends for a file that grew, shrank or was removed
  [varies by libcurl](libcurl-versions.md#multipart).
- **A file whose size is not the size of its content,** in `/proc` or
  `/sys`, was seen to send what a shrunk file sends. No test checks this.
- **A path replaced by a FIFO after the check** blocks the thread of the
  engine until a writer arrives, possibly forever. Every transfer on that
  engine then stalls, and a stop of the engine never returns, including the
  close of a session.

The checks narrow that window, and cannot close it. If you cannot trust the
file system, read the file yourself and send its bytes as a bytevector part.

A libcurl built without multipart support refuses `multipart` when you
submit, with reason `multipart-unsupported`. The low level accepts the same
parts as the body of a request. At the low level, relative paths are
resolved when the request is made, the bytes of a data part are copied at
each submit, and a file part is read by each transfer:

```scheme fragment
(make-curl-request url 'method 'post
                   'body '(multipart ("title" "Holiday") ("doc" (file "/tmp/a.txt"))))
```

## Timeouts and limits

- **`timeout-ms` bounds the complete call,** from its start. Each transfer
  gets the time that is left, including the transfer of a redirect or of a
  retry. At the bound, the call raises `&http-timeout`, with `&curl-timeout`
  of `(curl)`. `#f`, the default, means no bound.
- **`connect-timeout-ms`** bounds each connection, including its TLS
  handshake.
- **`body-limit`** bounds the bytes of the response body. Past the limit,
  the call raises `&curl-too-large` ([Errors](errors.md)).
- **Every transfer caps its response headers** at 1,000 lines or 102,400
  bytes, counted over the complete transfer. The count includes every head,
  including a 1xx head, the `CONNECT` response of a proxy, and the head of each auth
  round. It also includes the trailers. Past either cap, the transfer raises
  `&curl-too-large` with reason `header-limit`. No key sets the cap.

**The checks of a call pause Ctrl-C and garbage collection.** While a call
checks what you passed, a Ctrl-C waits, and the garbage collection of every
other thread waits too. For an ordinary call the pause is short, but it
grows with what you pass: a large body, a long form, many headers or params,
a long URL. Therefore bound what you accept from untrusted input before you
pass it. A URL longer than the libcurl cap of 8,000,000 bytes is refused
immediately, with reason `malformed-input`.

**A call that is escaped cancels its transfer.** An escape is a Ctrl-C whose
handler escapes, a timer whose handler escapes, a continuation, or an expiry
of a Chez engine. A call made inside a critical section is refused before it
sends anything: its wait could not end there.
