# Headers and JSON

A header is a `(NAME . VALUE)` pair of strings. This page describes how to
send headers, what is refused, how to read the headers of a response, and
then how to call a JSON API.

## Setting headers

`headers` is a list of `(NAME . VALUE)` strings. The headers of a session
are sent with every call that the session makes. The headers of a call are
sent with that call. `make-curl-request` of the low level accepts the same
key, for that request only.

```scheme fragment
(call-with-http-session 'headers '(("Accept" . "application/json"))
  (lambda (session)
    (http-get session "https://example.com/items" 'headers '(("X-Request-Id" . "42")))))
```

- **A header on a call replaces every session header of the same name,** in any A to Z letter case. The other session headers are sent first,
  in their order, and then the headers of the call. Only two keys drop a
  session header from a call: `user-agent`, below, drops the `User-Agent`
  header of the session, and `multipart` drops the `Content-Type` header of
  the session. A call can send any other session header empty.
- **Two headers of one name** are both sent, in order. A second `Host` is
  refused.
- **`user-agent`** is a separate key, which sets the libcurl `User-Agent`. A
  `User-Agent` header together with `user-agent`, in one request, is
  refused. A `User-Agent` header on a call replaces the `user-agent` of a
  session. `user-agent` on a call replaces the `user-agent` of a session,
  and drops a `User-Agent` header of the session. Therefore `user-agent` of
  `#f` on a call sends no `User-Agent`.
- **libcurl adds `Host` and `Accept: */*`** to every request, with `Host` as
  `:authority` over HTTP/2. libcurl also frames a body: with
  `Content-Length`, or, for a [stream](streams.md) with no `body-length`,
  with `Transfer-Encoding: chunked` over HTTP/1.1. libcurl sends no
  `User-Agent` unless you set one. A header that you set replaces the
  libcurl header of the same name: your `Host`, your `Accept`.
- **A body has no `Content-Type` unless you set one.** chez-curl removes the
  form type that libcurl would add. A `form` sends
  `application/x-www-form-urlencoded` unless your headers, including the
  headers of a session, set a `Content-Type`. `multipart` writes its own
  `Content-Type`. A `Content-Type` of a session is sent with every call,
  including a `GET` and a form.
- **An empty value is sent empty:** `("Accept" . "")` sends `Accept:` with
  nothing after it, and the libcurl `*/*` is not sent.
- **A header that libcurl adds cannot be dropped.** Set the header to
  replace it, or send it empty. The exception is the framing of libcurl:
  `Content-Length` and `Transfer-Encoding` cannot be set (`framing-header`,
  below). chez-curl removes two headers itself: the form type of a body, and
  the `Expect: 100-continue` that libcurl adds to a body past 1 MiB
  ([The high level](high-level.md#bodies-forms-and-params)).
- **A redirect keeps your headers,** with two exceptions. To another origin,
  a redirect drops `Authorization`, `Cookie` and, when the host changes,
  `Host`. A redirect that sends the next request as a `get` with no body
  also drops the headers of the body: `Content-*` (including a JSON
  `Content-Type`), `Digest`, `Last-Modified` and `Expect`. Such a redirect is
  a 303 of any method except `head`, or a 301 or 302 of a `post`
  ([Redirects and retries](redirects-and-retries.md#redirects)).

## What is refused

A header is checked when you make the request, the session or the call,
before anything is sent. A refusal raises `&curl-request-error`
([Errors](errors.md)). Its `curl-request-error-field` is `header-name`,
`header-value` or `user-agent`. For a header, its
`curl-request-error-value` is the name of the header, and never the value
of the header, which can be a secret.

| Reason | What |
|---|---|
| `not-a-token` | a name that is empty, or that contains a character that no HTTP token contains: a space, a `:`, a character past ASCII |
| `embedded-nul` | a value that contains U+0000, where C would end the value |
| `line-break` | a value that contains CR or LF, which would end the header line |
| `not-latin-1` | a value that contains a character above U+00FF, which has no byte |
| `surrounding-whitespace` | a value that starts or ends with a space, a tab, VT or FF, which libcurl would trim; such a character inside the value is kept |
| `duplicates-field` | a `User-Agent` header together with `user-agent`, or a second `Host` |
| `framing-header` | a `Content-Length` or `Transfer-Encoding`: libcurl frames the body |
| `proxy-authorization-header` | a `Proxy-Authorization`: the credentials of a proxy go in the proxy URL ([Auth and proxies](auth-and-proxies.md)) |

A name is matched in any letter case. `user-agent` follows the rules for
a value, and is a non-empty string or `#f`. Any other value, including `""`,
raises an assertion violation. Headers that are not a list of string pairs
also raise an assertion violation.

Other keys refuse a header that conflicts with them: `credentials` refuses
an `Authorization`; a cookie jar refuses a `Cookie` or a `Host`; `multipart`
refuses a `Content-Type` on a call; and `stream-buffer`, for a streamed
response, refuses an `Expect` that contains `100-continue`
([Errors](errors.md) lists each). Every high-level stream sets
`stream-buffer`: a `call-with-response-port` call, and a call whose body is
a producer. At the low level, `body 'stream` with no `stream-buffer` accepts
such an `Expect`.

## Reading response headers

- **`http-response-headers`** returns every header of the response, as
  `(NAME . VALUE)` strings, in the order of libcurl. The headers of a
  redirect are in the entry of that redirect in `http-response-history`.
- **`http-response-header RESPONSE NAME`** returns the first header of that
  name, in any A to Z letter case, or `#f`. For a name that occurs
  more than one time, such as `Set-Cookie`, read the list.
- **Each name and value is Latin-1:** one character per byte, so no byte is
  lost. A value that the server wrote in UTF-8 is returned as one character
  per byte. To read it as UTF-8:

  ```scheme fragment
  (utf8->string (string->bytevector value (make-transcoder (latin-1-codec))))
  ```

- **Every transfer caps its response headers** at 1,000 lines or 102,400
  bytes. Past the cap, the transfer raises `&curl-too-large` with reason
  `header-limit` ([The high level](high-level.md#timeouts-and-limits)).
- At the low level, `curl-response-headers` returns the same list.
- On libcurl 8.5.0, an empty value is returned as a single CR, in both lists
  ([What varies by libcurl](libcurl-versions.md#responses-and-requests)).

## A JSON API

**chez-curl has no JSON support.** A body is bytes, and you decide what the
bytes mean. To send and read JSON, use a JSON library. The example uses
[jsonparse](https://github.com/Kiyomi-Computation-Systems/jsonparse), an
R6RS library, through `(jsonparse easy)`.

**Getting jsonparse:** jsonparse is a submodule of this repository, for the
example only. byte-machine, which the parser of jsonparse imports, is a
submodule of jsonparse. Fetch both one time, in a clone, and link them into
`build/scheme-libs`. Then start the test server, in a separate terminal, and
run the example against the address after `"http":` in the line that the
test server prints ([the examples](README.md#the-examples)):

```sh
git submodule update --init --recursive
make deps
node tests/origin.mjs        # in its own terminal; prints the http address
scheme --libdirs src:build/scheme-libs --program examples/json-api.sps http://127.0.0.1:PORT
```

In your own program, put the `src` directory of jsonparse and the `src`
directory of byte-machine on the library path, together with the `src`
directory of chez-curl. Here they are `vendor/jsonparse/src` and
`vendor/jsonparse/vendor/byte-machine/src`, and `make deps` links their
libraries into `build/scheme-libs`.

The `/json` path of the test server represents an API that requires its
headers. It responds with 406 unless `Accept` contains `application/json`.
For a body, it responds with 415 unless the media type of the body is
`application/json`. The `Accept` of a session is sent with every
call. The `POST` adds its `Content-Type`, and sends the bytes that
`json->bytevector` writes:

```scheme example=examples/json-api.sps
;; Every call of this session sends the Accept of the session.
(call-with-http-session 'headers '(("Accept" . "application/json")) 'timeout-ms 10000
  (lambda (session)
    (define url (string-append base "/json"))
    ;; A GET: the API returns what it received.
    (let ((got (json-answer (http-get session url) 200)))
      (show (list (json-ref got "method") (json-ref got "accept"))))
    ;; A POST adds its Content-Type, and sends the bytes of the JSON.
    (let ((got (json-answer
                (http-post session url
                           'headers '(("Content-Type" . "application/json"))
                           'body (json->bytevector '(("name" . "Ada") ("langs" . #("Scheme" "C")))))
                201)))
      (show (list (json-ref got "bytes") (json-ref got "json" "name") (json-ref got "json" "langs" 1))))
    ;; A header on a call replaces the same session header: the API returns 406.
    (let ((got (json-answer (http-get session url 'headers '(("Accept" . "text/html"))) 406)))
      (show (list (json-ref got "error") (json-ref got "accept"))))
    ;; A body that is not JSON raises &json-error, with a reason and a byte offset.
    (show (guard (e ((json-error? e) (list (json-error-reason e) (json-error-offset e))))
            (bytevector->json (http-response-body (http-get session (string-append base "/status/200"))))))))
```

Each response is checked by its status and by the media type of its
`Content-Type`, without the parameters, and is then decoded:

```scheme example=examples/json-api.sps
;; media-type : String -> String
;; The type and subtype of a Content-Type: the text before any ;, which begins
;; the parameters, such as charset, with no space or tab at either end, and
;; with A to Z as a to z.
(define (media-type value)
  (define (before-semicolon cs)
    (if (or (null? cs) (char=? (car cs) #\;)) '() (cons (car cs) (before-semicolon (cdr cs)))))
  (define (drop-blanks cs)
    (if (and (pair? cs) (memv (car cs) '(#\space #\tab))) (drop-blanks (cdr cs)) cs))
  (list->string
   (map (lambda (c) (if (char<=? #\A c #\Z) (integer->char (+ (char->integer c) 32)) c))
        (reverse (drop-blanks (reverse (drop-blanks (before-semicolon (string->list value)))))))))

;; json-answer : Response Integer -> Any
;; The body of the response, decoded from its bytes, when the status is STATUS
;; and the media type of the Content-Type is application/json. Otherwise an error.
(define (json-answer response status)
  (let ((type (http-response-header response "Content-Type")))
    (unless (and (= (http-response-status response) status)
                 type (string=? (media-type type) "application/json"))
      (error 'json-answer "not the JSON answer expected" (http-response-status response) type))
    (bytevector->json (http-response-body response))))
```

```text output=examples/expected/json-api.out
("GET" "application/json")
(37 "Ada" "C")
("not-acceptable" "text/html")
(unexpected-byte 0)
```

- **Decode the bytes of the body,** `http-response-body` with
  `bytevector->json`, not `http-response-text` with `string->json`. The text
  has U+FFFD in place of a malformed sequence and has no leading byte-order
  mark, so a broken body reads as a correct body. `bytevector->json` refuses
  both, at the byte.
- **A body that is not JSON raises `&json-error`,** with
  `json-error-reason`, such as `unexpected-byte`, `invalid-utf8` or
  `unexpected-eof`, and `json-error-offset`, the byte offset. The last line
  above is the body of `/status/200`, `status 200`, which is not JSON from
  its first byte.
- **Check the status and the type first.** A 404 or the error page of a
  proxy can be HTML.
- **Set `Content-Type` on the call that sends the body.** The headers of a
  session are sent with every call, including a `GET`.
