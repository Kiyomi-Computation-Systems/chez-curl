# The low level: `(curl)`

`(curl)` is the library that `(http-client)` is built on. A request is data.
An engine runs the request on a separate thread, and returns a token
immediately. You read the response from the token when the transfer ends.
Nothing is followed or retried for you.

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

```scheme example=examples/engine-and-tokens.sps
;; One engine: a separate thread, which runs every transfer submitted.
(define engine (make-curl-engine))

;; A request is data. curl-request-with makes another request from it.
(define ok (make-curl-request (string-append base "/status/200") 'timeout-ms 10000))
(define created (curl-request-with ok 'url (string-append base "/status/201")))
(define accepted (curl-request-with ok 'url (string-append base "/status/202")))

;; A submit returns a token immediately. An await waits for the response.
(display (curl-response-status (curl-token-await (curl-submit engine ok))))
(newline)
```

## Engines

- **`(make-curl-engine)`** starts a thread, which runs every transfer
  submitted to it, many at the same time. It loads libcurl first, on your
  thread.
- **`(curl-engine-stop ENGINE)`** ends every transfer of the engine as
  stopped, frees them all, and returns after the thread of the engine has
  ended. A later stop returns immediately. A later submit raises
  `&curl-engine-error` with reason `stopped`. An engine that failed ended
  its transfers as failed at that time, and a submit to that engine raises
  the failure of the engine.
- **Stop every engine that you make.** The thread, the connections and the
  jars of an engine are native objects, and nothing frees them for you.
- **Reference `(curl)` on one thread before other threads use it.** A
  program that imports `(curl)` loads the library before the first line of
  the program. Code that first reaches `(curl)` by `eval`, or at the REPL,
  from several threads at the same time can get the Chez error
  `cyclic dependency`.

[What varies by libcurl](libcurl-versions.md#engines-and-groups) describes
what engines do on some libcurl versions, including the wait for a stalled
name lookup.

## Requests

`(make-curl-request URL KEY VALUE ...)` makes a request for an `http://` or
`https://` URL. Each key is given at most one time. A key that is omitted
has its default, which is the libcurl default. [Reference](reference.md)
lists every key, and [Headers and JSON](headers-and-json.md) describes what
`headers` sends and refuses.

- **A request is checked when you make it.** A key that it does not accept,
  a key given twice, or a key with no value is refused by name, with reason
  `unknown-key`, `repeated-key` or `missing-value`. Then each value is
  checked: for example, a body with `get` or `head` is refused with reason
  `body-not-allowed`. A submit checks the request again, on copies of your
  strings and lists, and refuses a request that changed after you made it.
- **`(curl-request-with REQUEST KEY VALUE ...)`** makes a new request. The
  given keys are replaced, `url` too when it is given, and the other keys
  are kept.
- **`(curl-request-check REQUEST)`** runs the checks of a submit, raises
  what those checks raise, and sends nothing. Use it to check a batch before
  you submit any request of the batch.
- **Each key has an accessor,** from `curl-request-url` to
  `curl-request-cookie-jar`. An accessor returns what the request contains:
  the same strings and lists that you passed. The exceptions are the proxy
  URL, the CA file of the proxy, the credentials and a multipart body, which
  are returned as new copies.
- **A printed request, token or engine shows only its type,**
  `#<curl-request>`, never its contents.

## Tokens

`(curl-submit ENGINE REQUEST [MAILBOX [CALLBACK]])` queues the transfer and
returns its token immediately.

- **`curl-token-await`** waits for the transfer, and returns its response,
  or raises the condition that the transfer ended with. Any thread may await
  a token, any number of times.
- **`curl-token-wait TOKEN MS`** returns whether the transfer ended within
  MS milliseconds. The transfer continues in both cases.
- **`curl-token-done?`** and **`curl-token-outcome`** never wait and never
  raise. The outcome is the response, or the condition that the await would
  raise, as data, or `#f` before the end.
- **`curl-token-cancel`** ends the transfer as cancelled, and returns
  immediately. A transfer that has ended keeps its outcome.
- **Every wait sleeps between its checks,** so Ctrl-C reaches it. No wait
  may run inside a critical section.

A response has `curl-response-status`, `curl-response-http-version`,
`curl-response-effective-url`, `curl-response-headers`, `curl-response-body`,
a bytevector, and `curl-response-timings`. The timings are the microseconds
from the start to the end of `name-lookup`, `connect`, `tls-handshake`,
`first-byte` and `total`, with 0 for a phase that was skipped.

A streamed body also belongs to a token: see [Streams](streams.md).

## Mailboxes

A mailbox collects finished tokens, from any number of engines, oldest first:

```scheme example=examples/engine-and-tokens.sps
;; With a mailbox, each token goes there when its transfer ends. Transfers
;; end in no fixed order: sort the results.
(define mailbox (make-curl-mailbox))
(for-each (lambda (request) (curl-submit engine request mailbox))
          (list ok created accepted))
(let loop ((left 3) (statuses '()))
  (if (= left 0)
      (begin (write (list-sort < statuses)) (newline))
      (let ((token (curl-mailbox-take mailbox 10000)))
        (loop (- left 1)
              (cons (curl-response-status (curl-token-await token)) statuses)))))
```

- **`curl-mailbox-take MAILBOX MS`** removes and returns the next finished
  token. It waits up to MS milliseconds, and returns `#f` when no
  token finishes in that time.
- **`curl-mailbox-deliver MAILBOX MS`** takes a token in the same way, and
  then calls the callback of the token with the token, on your thread. The
  callback is the one passed to `curl-submit`. A raise in the callback
  leaves through `curl-mailbox-deliver`. A callback needs a mailbox.
- **If an interrupt handler escapes from a take,** that token possibly never
  comes out of the mailbox, though its outcome is kept. Where a handler can
  escape, keep your tokens, and await them.

## URLs

These procedures read and build URLs with the URL parser of libcurl, the
same parser that a transfer uses:

```scheme fragment
(curl-url-part "https://u@example.com:8443/a?b#c" 'port)      ; 8443
(curl-url-part "https://example.com/a" 'port)                 ; 443
(curl-url-append-query "https://example.com/s?q=1" "page=2")  ; "https://example.com/s?q=1&page=2"
(curl-url-resolve "http://example.com/a/b/c" "../d?x=2")      ; "http://example.com/a/d?x=2"
(curl-url-with-fragment "http://example.com/a" "top")         ; "http://example.com/a#top"
```

- **`curl-url-part URL PART`** returns one part. PART is `url`, for the
  complete URL; or `scheme`, `user`, `password`, `host`, `path`, `query`,
  `fragment` or `zoneid`, which return a string, or `#f` for a part that the
  URL lacks; or `port`, which returns a number, the default port of the
  scheme when the URL contains no port. An IPv6 host is returned without its
  zone ID.
- **`curl-url-append-query URL PART`** appends PART, already encoded, to the
  query. It adds a `&` first, unless the query is empty or ends in `&`. PART
  is sent as written, and the fragment is kept.
- **`curl-url-resolve BASE REFERENCE`** resolves REFERENCE against BASE. A
  string is sent as UTF-8. A bytevector contains the bytes of a header: each
  byte at or below 0x20, and each byte 0x7F and above, is encoded as `%XX`
  first.
- **`curl-url-with-fragment URL FRAGMENT`** replaces the fragment, or clears
  it with `#f` or `""`. A bytevector is encoded in the same way.

A refusal raises `&curl-url-error`, which has the input, a reason and a code
([Errors](errors.md)).

**The parser of libcurl is not an RFC 3986 parser.** It accepts
`http://example.com/a%zz` unchanged, changes `http:/example.com/x` into
`http://example.com/x`, and keeps the case of a host and an explicit default
port: `HTTP://Example.COM:80/x` is returned as `http://Example.COM:80/x`.
Therefore, compare origins by scheme, lower-cased host and port, never as
strings. For a strict RFC 3986 result, check the string with a strict
parser, such as uriparse, before you pass it to chez-curl. More results of
the parser [vary by libcurl](libcurl-versions.md#urls).
