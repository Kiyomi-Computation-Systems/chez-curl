# Redirects and retries

`(http-client)` follows redirects by the rules of `(http-client)`, not the
rules of libcurl. It retries only by a policy that you set. Each request
that a redirect or a retry makes is a separate transfer.

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

```scheme example=examples/session-retries.sps
(call-with-http-session 'timeout-ms 10000
                        'retry (make-http-retry 'attempts 3 'backoff-ms 10 'statuses '(503))
  (lambda (session)
    ;; A redirect is followed. The 302 joins the history of the response.
    (let ((response (http-get session (string-append base "/redirect/302?to=/status/200"))))
      (show (http-response-status response) " "
            (map http-response-status (http-response-history response))))
    ;; The server responds to this URL with 503 twice, then with 200.
    (let ((url (string-append base "/parts?key=" (unseen-key session "example-retry-")
                              "&fail=2")))
      ;; retry #f on a call overrides the policy of the session, so the call
      ;; returns the 503.
      (show (http-response-status (http-get session url 'retry #f)))
      ;; With the policy, the second 503 is retried, and the call returns the
      ;; 200 that follows. A retried response joins no history.
      (let ((response (http-get session url)))
        (show (http-response-status response) " " (http-response-history response))))))
```

```text output=examples/expected/session-retries.out
200 (302)
503
200 ()
```

The `/parts?key=K&fail=2` path of the test server responds with 503 to the
first two requests for K. The test server counts each key for as long as it
runs. `unseen-key` picks a key that the test server has never counted, so
every run of the example prints the same output.

## Redirects

A call follows a 301, 302, 303, 307 or 308 whose first `Location` is not
empty and not blank. A call follows at most `redirects` redirects: 20,
unless the session or the call sets another number. `#f` follows no
redirect, and the call returns the redirect response. Each response that the
call followed joins the history, oldest first.

- **The `Location` is resolved** against the URL that the transfer asked
  for. A `Location` that is `#` and a fragment keeps that URL, with the new
  fragment. A `Location` with no `#` keeps the fragment of that URL.
- **To another origin,** which is another scheme, host or port, the call
  drops `Authorization`, `Cookie` and its `credentials`. The call also drops
  `Host` when the host changes. A dropped header stays dropped, even when a
  later redirect returns to the first origin. **Every other header
  follows,** so an `X-Api-Key` header reaches the new origin too. No request
  contains a `Proxy-Authorization` header: that header is refused when you
  make a request.
- **A `user:pass@` in the URL** stays for a `Location` that is a path or a
  query. A `Location` that contains a host, `//host/p` or a complete URL,
  carries its own `user:pass@`, or none.
- **A redirect from `https` to `http` is refused,** unless `allow-downgrade`
  is `#t`.
- **A 303 changes every method except `head` to `get`.** A 301 and a 302
  change a `post` to `get`. The body is then dropped, together with your
  `Content-` headers, `Digest`, `Last-Modified` and `Expect`.
- **Every other key follows:** the HTTP version, the proxy and its
  credentials, and the cookie jar of a session, even to another origin. The
  next request can therefore be refused as any request would be:
  - `prior-knowledge-over-https`, for an `https://` URL with prior
    knowledge;
  - `credentials-beside-userinfo`, for a redirect within the origin to a URL
    that contains a user;
  - `proxy-tls-in-tls`.
- **The body of a producer is never sent twice.** After libcurl has asked
  for the body, a 307 or 308, or a 301 or 302 of any method except `post`,
  raises with reason `body-not-replayable` ([Streams](streams.md)).

A redirect that the rules do not follow raises `&http-redirect-error`, with
one of these reasons: `too-many-redirects`; `bad-location`, for a `Location`
that is not a URL, or whose scheme is not `http` or `https`;
`insecure-redirect`; or `body-not-replayable`.
`http-redirect-error-response` returns the response, and
`http-redirect-error-location` returns the `Location` of the response.

Which `Location` is not a URL
[varies by libcurl](libcurl-versions.md#redirects-and-retries). 7.85.0
follows `javascript:alert(1)` as a relative path, and later versions refuse
it with reason `bad-location`. Two `Location` headers vary too: 7.85.0, 8.5.0
and 8.7.1 follow the first header, and 8.20.0 and 8.23.0 fail the transfer
with code 8.

## Retries

Nothing is retried unless the session or the call sets a policy, made by
`make-http-retry`. `retry #f` on a call turns off the policy of its session.

| Key | What | Default |
|---|---|---|
| `attempts` | transfers per step, including the first transfer | 3 |
| `backoff-ms` | the wait before the first retry; the wait doubles for each later retry | 200 |
| `max-backoff-ms` | the longest wait, also for a `Retry-After` | 10000 |
| `jitter` | `#t` waits a random share of the backoff; `#f` waits the backoff itself | `#t` |
| `statuses` | the statuses that are retried, 400 to 599 | `(429 503)` |
| `methods` | the methods for which a status is retried, or a failure after a request was sent | `(get head put delete)` |

- **A step is one URL.** A step makes at most the attempts of the policy,
  and a redirect starts the count again.
- **A status is retried** when the `statuses` of the policy contain the
  status and the `methods` of the policy contain the method of the call. A
  proxy that refused a `CONNECT` with a status counts as a response with
  that status.
- **A failure is retried** when it is a connect failure, a send-receive
  failure or a timeout failure. The exception is the bound of the call
  itself, which is not retried. A failure is retried for any method when
  nothing was sent, and otherwise only for a method in `methods`. On libcurl
  8.7.0 and 8.7.1 the size of a transfer is unknown, so a transfer that ran
  counts as sent. A `post` on those versions is therefore not retried after
  a refused connect.
- **The wait** is the backoff, capped, or a random share of it with
  `jitter`. For a retried status with a `Retry-After`, the wait is the
  `Retry-After`, in seconds or as a date. When the wait is longer than
  `max-backoff-ms`, or longer than the time that the call has left, no retry
  is made.
- **A retried response joins no history.** `http-exchange-transfers`, applied
  to the condition that a call raises, counts every transfer.
- **When a retry runs out of time** and has sent nothing, the call returns
  the last response that it retried, or raises the last failure. When the
  request was possibly sent, the call raises `&http-timeout`.
- **The body of a producer** is never retried after libcurl has asked for
  it. A refused connect, before libcurl asks, is still retried.

**libcurl resends without a policy:** a request on a reused connection that
died before any response byte, and an HTTP/2 stream that the server refused
with `REFUSED_STREAM`. libcurl resends up to five more times, and it also
resends a `post`. The attempts of a policy multiply these resends: a `get` retried 3
times can reach such a server 18 times.
