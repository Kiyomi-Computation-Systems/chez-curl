# Cookies

A cookie jar keeps the cookies that servers set, and sends each cookie back
where it belongs. Nothing keeps cookies unless you ask: no request sends or
stores a cookie without a jar.

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

## At the high level

A session made with `cookies #t` keeps a jar on its engine. Every call of the
session carries the jar. Every request that a redirect makes carries the jar
too, even to another origin: libcurl matches cookies to hosts. Closing the
session frees the jar.

```scheme fragment
(call-with-http-session 'cookies #t
  (lambda (session)
    (http-get session "https://example.com/login")
    (http-session-cookies session)))     ; its cookies, as lines
```

- `http-session-cookies` reads the cookies of the jar, and
  `http-session-load-cookies!` loads lines into the jar. They work as the
  read and the load of the low level work (below).
- A call accepts no `cookies` key: the jar belongs to the session.
- A `Cookie` or `Host` header, on the session or on a call, is refused
  together with a jar, with reason `cookie-beside-jar`.
- On a session made without cookies, both procedures raise an assertion
  violation.

## At the low level

A jar belongs to an engine. Pass the jar to each request whose cookies the
jar should keep:

```scheme example=examples/cookie-jar.sps
(define engine (make-curl-engine))
(define jar (make-curl-cookie-jar engine))

;; fetch : String -> Response
(define (fetch path)
  (curl-token-await
   (curl-submit engine (make-curl-request (string-append base path)
                                          'cookie-jar jar 'timeout-ms 10000))))
```

Read the cookies of the jar, load lines into the jar, and close the jar:

```scheme example=examples/cookie-jar.sps
;; A load accepts lines in the form in which a read returns them.
(curl-cookie-jar-load! jar '("127.0.0.1\tFALSE\t/\tFALSE\t0\tsize\tlarge"))
(for-each (lambda (line) (write line) (newline))
          (list-sort string<? (curl-cookie-jar-cookies jar)))

(curl-cookie-jar-close! jar)
(curl-engine-stop engine)
```

- **The rules are the rules of libcurl:** which cookies are kept, and which
  cookies go to which host and path. The rules
  [vary by version](libcurl-versions.md#cookies).
- **A jar stores only cookies,** in memory: no file, and no HSTS entry.
- **A line is a Netscape line,** `DOMAIN TAILMATCH PATH SECURE EXPIRY NAME
  VALUE`, tab-separated, with `#HttpOnly_` before the domain of an HttpOnly
  cookie. A line is a Latin-1 string in both directions: each byte is one
  character. The order of the lines changes, so sort the lines before you
  compare them.
- **A close frees the jar** when no transfer uses the jar, and stopping an
  engine frees every jar of the engine. A second close does nothing.
- **Each jar procedure waits for the engine,** with no bound, as a stop does.
  No jar procedure may run inside a critical section. A jar of a stopped or
  failed engine raises what a submit to that engine would raise.
- **A load is slow for many lines,** about n², and runs on the thread of the
  engine, so the other transfers of the engine wait for the load.
- **When libcurl refuses** to make, read or load a jar, the procedure raises
  the Chez condition `&error`, not a chez-curl condition.

## What a load accepts

A load accepts a line in the form in which a read writes it. A load checks
every line before it loads any line. A line needs:

- seven fields, with no control character, U+0000 to U+001F or U+007F, in
  any field;
- `TRUE` or `FALSE` in the second field and in the fourth field. The domain
  starts with a dot exactly when the second field is `TRUE`;
- a domain, after any `#HttpOnly_`, that is not empty and does not start
  with `#`, and no `Set-Cookie:` line;
- a path that starts with `/`;
- an expiry of decimal digits, at most 9223372036854775807;
- a name; no `;` in the name or the value, and no `=` in the name;
- a name and a value of at most 4,096 bytes together;
- a name that starts with `__Secure-` or `__Host-`, in any letter case,
  only when the fourth field is `TRUE`. For `__Host-`, the path must also be
  `/` and the second field `FALSE`;
- no character above U+00FF.

Any other line is refused with reason `cookie-line`. The refusal reports the
index of the line, from 0, and never the text of the line: the value of a
cookie is a secret. Nothing is loaded in that case.

On some versions, a read can return lines that a load refuses: see
[What varies by libcurl](libcurl-versions.md#cookies).

## Refusals

- **When you make the request:** a `Cookie` or `Host` header together with a
  jar, in any letter case and with any value, is refused with reason
  `cookie-beside-jar`. Otherwise libcurl would send a second `Cookie`, or
  match the jar against your `Host`.
- **When you submit:** a jar of another engine is refused with reason
  `cookie-jar-engine`, and a closed jar with reason `cookie-jar-closed`. A
  close that happens during a submit fails the token of that submit with the
  same reason.
- **A long head on 7.85.0** can leave a request unfinished until its
  timeout. The 7.85.0 cap on the `Cookie` line counts all the head written
  before the `Cookie` line, including the request line, `Host`,
  `Authorization` and `User-Agent`. Pass a `timeout-ms`
  ([What varies](libcurl-versions.md#cookies)).

## The hatch

`(curl unsupported)` refuses the options that a jar sets, and the options
that would reach into a jar. [The hatch](hatch.md) lists those options, and
the few related options that it still accepts.
