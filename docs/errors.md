# Errors

**A status is data.** A 404 or a 503 is a response: the call returns it. A
call raises when the call was refused before it was sent; when its transfer
failed; when a response passed a limit that you allowed, which is a body
past `body-limit` or headers past the cap; and when the call met a redirect
that it will not follow.

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

```scheme example=examples/errors.sps
    ;; A 404 is a response, not an error.
    (show (http-response-status (http-get session (url "/status/404"))))
    ;; The timeout-ms of the call passed: &http-timeout, with &curl-timeout
    ;; from (curl).
    (show (guard (e ((http-timeout? e)
                     (list 'timeout (http-timeout-timeout-ms e) (curl-timeout? e))))
            (http-get session (url "/pattern/10?delay=2000") 'timeout-ms 200)))
    ;; A body past body-limit: &curl-too-large. Here the Content-Length shows
    ;; that before any byte arrives, so libcurl refuses it: perform-failed.
    (show (guard (e ((curl-too-large? e)
                     (list 'too-large (curl-transfer-error-reason e))))
            (http-get session (url "/pattern/100000") 'body-limit 1000)))
    ;; A request refused before anything is sent: &curl-request-error,
    ;; which reports the field and the reason, never a secret.
    (show (guard (e ((curl-request-error? e)
                     (list (curl-request-error-field e) (curl-request-error-reason e))))
            (curl-request-check
             (make-curl-request "https://example.invalid/"
                                'http-version 'http/2-prior-knowledge))))
```

```text output=examples/expected/errors.out
404
(timeout 200 #t)
(too-large perform-failed)
(http-version prior-knowledge-over-https)
```

## The types

Every chez-curl condition type except `&http-exchange` is a `&curl-error`,
under the R6RS `&error`:

```text
&curl-error
  &curl-library-unavailable   libcurl was refused at the load
  &curl-request-error         a request's key or value refused
  &curl-url-error             a URL refused
  &curl-transfer-error        a transfer that failed
    &curl-timeout  &curl-connect-error  &curl-send-receive-error
    &curl-tls-error  &curl-protocol-error  &curl-too-large
  &curl-engine-error          an engine stopped, or failed
  &curl-wrong-thread          a port or handle used from another thread
  &curl-embedded-nul          a string holding U+0000, which C would read short
  &http-error                 the high level's own
    &http-request-error  &http-redirect-error  &http-timeout  &http-group-error
```

Each type has a predicate, such as `curl-timeout?`, and accessors for its
fields. Each type with reasons exports the list of its reasons, such as
`curl-request-error-reasons`. A wrong argument raises an assertion
violation, as in R6RS.

**A condition that a call raises carries `&http-exchange`:** the method and
URL as you passed them, the history, and `http-exchange-transfers`, the
number of transfers that the call made. A low-level condition passes through
a call compounded in this way. To catch the types of `(curl)`, import
`(curl)` too.

## Handling a condition

- **Read the reason, a symbol.** chez-curl defines the reason, and the
  reason is the same on every libcurl version, with two exceptions. The
  reason of a refused URL is the name of the libcurl code, which changes
  with the version ([What varies](libcurl-versions.md#urls)). On 7.85.0, the
  hatch reports an owned option that this libcurl does not know as
  `unknown-option` ([What varies](libcurl-versions.md#the-hatch)).
- **Never match only a code, a class or a message.** The code of a failed
  transfer is the libcurl code, and changes with the version. The class
  changes with the code. A refused `CONNECT` fails with code 56,
  `&curl-send-receive-error`, on 7.85.0, 8.5.0 and 8.7.1, and with code 7,
  `&curl-connect-error`, on 8.20.0 and 8.23.0. Prior knowledge to an
  HTTP/1.1 server is a send-receive failure or a protocol failure, by
  version and by race. To catch a failed transfer, catch
  `&curl-transfer-error`, then read its reason, and its connect code for a
  proxy.
- **Every refusal reports a field, a kind or an index, and never your
  secret.** A string in the place of a key, a request or a response is
  reported by its kind, `(kind string)`. A refused URL is reported by its
  field, `url`. The value of a header is reported by the name of the header.
  A credential is reported by its scheme and part. `curl-url-error-input`
  still returns the URL.
- **A `guard` around `curl-token-await`** also catches what your own Ctrl-C
  handler raises during the wait. To distinguish the two, wait with
  `curl-token-wait`, outside any guard, and then read `curl-token-outcome`.

## A failed transfer

`&curl-transfer-error` has a reason, the libcurl code, `-strerror` and
`-error-buffer`, which are the text from libcurl, and two numbers:

- **`curl-transfer-error-request-size`:** the bytes of the request that were
  sent, 0 when no byte was sent. A retry policy reads this number. The value
  is `#f` when the number is unknown: for a transfer that was cancelled or
  stopped, and for any transfer on libcurl 8.7.0 and 8.7.1, the Apple
  libcurl, whose count is broken. For a multipart body, the count differs by
  version ([What varies](libcurl-versions.md#multipart)).
- **`curl-transfer-error-connect-code`:** the status with which a proxy
  refused the `CONNECT` of the transfer, or `#f`.

| Reason | What |
|---|---|
| `perform-failed` | libcurl ended the transfer with a code; the code decides the class (below) |
| `body-limit` | the body passed `body-limit` while it arrived |
| `header-limit` | the response headers passed the cap: 1,000 lines or 102,400 bytes over the complete transfer |
| `callback-raised` | something raised inside a callback of chez-curl; `-recorded` contains what was raised |
| `setopt-failed` | libcurl refused the value of an option; `-option` reports the option |
| `unknown-option` | the loaded libcurl does not know an option |
| `no-handle` | libcurl made no handle |
| `cancelled` | you cancelled the transfer |
| `stopped` | the engine of the transfer stopped |
| `pause-failed` | libcurl failed to resume a paused stream |
| `body-length-mismatch` | a streamed body ended before `body-length`, or a piece went past `body-length` |
| `body-not-replayable` | libcurl wanted to send a streamed body again |
| `part-file` | a file part was not a regular file when the engine started the transfer, did not open, or was refused by libcurl |
| `mime-failed` | libcurl failed to make the multipart body |

**The classes,** for `perform-failed`, follow the libcurl code. A code that
no class lists raises the base type. A class is the kind of failure that the
libcurl code means, so the class changes when the code changes:

| Class | Codes |
|---|---|
| `&curl-timeout` | 28 |
| `&curl-connect-error` | 5, 6, 7, 45, 96, 97 |
| `&curl-send-receive-error` | 18, 52, 55, 56 |
| `&curl-tls-error` | 35, 53, 54, 58, 59, 60, 64, 66, 77, 80, 82, 83, 90, 91, 98, 101 |
| `&curl-protocol-error` | 1, 8, 16, 61, 92, 95 |
| `&curl-too-large` | 63, 100, and the reasons `body-limit` and `header-limit` |

**A body that is too large** raises `&curl-too-large` in both cases. When
the `Content-Length` of the response already passes `body-limit`, libcurl
refuses the body before any byte arrives: code 63, reason `perform-failed`.
When the length is not known, the body is refused while it arrives, with
reason `body-limit`.

**The header cap** raises `&curl-too-large` with reason `header-limit`,
whatever libcurl code comes with it. A call raises this condition.
`call-with-response-port` raises it before your procedure is called. A
stream whose cap is passed inside the head never publishes the head, and the
port of the stream raises the condition. Some heads reach a limit of libcurl
itself first, and then fail with the libcurl code, depending on the version
([What varies](libcurl-versions.md#errors)).

## The other types

| Type | Reasons |
|---|---|
| `&curl-library-unavailable` | `invalid-override`, `not-found`, `load-failed`, `below-floor`, `no-ssl`, `missing-api` ([TLS and the environment](tls-and-environment.md)) |
| `&curl-url-error` | the libcurl reasons, each the name of a libcurl code: `malformed-input`, `bad-port-number`, `unsupported-scheme`, `bad-hostname` and others, and `#f` for a code newer than the codes of the floor version; and the chez-curl reasons: `scheme-not-http`, `embedded-nul`, `not-utf-8`, `query-not-kept` |
| `&curl-engine-error` | `stopped`; `failed`, with the condition that broke the engine in `curl-engine-error-condition` |
| `&curl-wrong-thread` | none: `-who` reports the operation, and `-expected` and `-actual` report the threads |
| `&http-redirect-error` | `too-many-redirects`, `bad-location`, `insecure-redirect`, `body-not-replayable` ([Redirects](redirects-and-retries.md)) |
| `&http-timeout` | none: `http-timeout-timeout-ms` is the bound that passed |
| `&http-group-error` | `wrong-thread`, `closed`, `cancelled` ([Groups](groups.md)) |

**`&http-request-error`** is for a key or a value that the high level
checks: `unknown-key`, `repeated-key`, `missing-value`, `body-and-form`,
`multipart-beside-body`, `body-not-allowed`, `not-a-body`,
`not-name-value-pairs`, `not-a-redirect-count`, `not-a-boolean`,
`not-a-retry-policy`, `not-an-attempt-count`, `not-a-backoff`,
`not-a-status-list`, `not-a-method-list`, `not-a-limit`, `stream-in-group`
and `body-length-mismatch`. Each condition reports the field and the refused
value.

**`&curl-request-error`** is for a refused field of a request, when you make
the request, check it or submit it. The page of each topic describes when:

| Reasons | Page |
|---|---|
| `unknown-key`, `repeated-key`, `missing-value`, `body-not-allowed` | [The low level](low-level.md) |
| `embedded-nul`, `line-break`, `not-latin-1`, `not-a-token`, `surrounding-whitespace`, `duplicates-field`, `framing-header`: a header or a user agent | below |
| `part-bytes`, `part-empty`, `multipart-empty`, `multipart-content-type`, `part-file`, `multipart-unsupported` | [The high level](high-level.md#multipart) |
| `stream-with-rounds`, `body-length-without-stream`, `body-length-mismatch` | [Streams](streams.md) |
| `prior-knowledge-over-https`, `prior-knowledge-through-proxy` | [The HTTP version](http-version.md) |
| `credentials-bytes`, `credentials-empty`, `credentials-beside-userinfo`, `credentials-beside-authorization`, `digest-with-stream`, `proxy-url`, `proxy-scheme`, `proxy-url-parts`, `proxy-authorization-header`, `proxy-tls-without-https-proxy`, `proxy-tls-in-tls`, `https-proxy-unsupported` | [Auth and proxies](auth-and-proxies.md) |
| `cookie-line`, `cookie-jar-engine`, `cookie-jar-closed`, `cookie-beside-jar` | [Cookies](cookies.md) |
| `pkcs11-url`, `environment-override`, `keychain-fallback` | [TLS and the environment](tls-and-environment.md) |
| `owned-option`, `unsupported-type`, `unknown-option`, `repeated-option` | [The hatch](hatch.md) |

**A header** is a `(NAME . VALUE)` pair of Latin-1 strings. These are
refused:

- a NUL, with reason `embedded-nul`;
- a CR or LF, with reason `line-break`;
- a character above U+00FF, with reason `not-latin-1`;
- a name that is empty or is not an HTTP token, with reason `not-a-token`;
- a value that starts or ends with a space, a tab, VT or FF, with reason
  `surrounding-whitespace`;
- a `User-Agent` header together with `user-agent`, or a second `Host`, with
  reason `duplicates-field`;
- a `Content-Length` or `Transfer-Encoding`, which libcurl writes, with
  reason `framing-header`.
