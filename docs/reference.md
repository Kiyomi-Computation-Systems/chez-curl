# API reference

This page has one entry for every name that `(curl)`, `(curl unsupported)`
and `(http-client)` export. `(http-client)` is the high level, for most
programs. `(curl)` is the low level below it. `(curl unsupported)` is the
escape hatch. The [index](README.md) lists the guide pages that explain each
part.

Types are written in the notation of Typed Racket: `[x]` is an optional
argument, `(U a b)` is either type, `a -> b` is a procedure, `Any ...` is
any number of further arguments, and `'name` is that symbol. These names are
used:

```text
Natural           an exact integer, 0 or more
Positive-Integer  an exact integer, 1 or more
Headers           (Listof (Pairof String String)), each name and value Latin-1
Libcurl-Info      what loaded-libcurl reports
Request           a low-level request, made by make-curl-request
Engine            a thread that runs transfers, made by make-curl-engine
Token             one transfer, curl-submit's answer
Mailbox           a box of finished tokens, made by make-curl-mailbox
Head              a streamed response's final head, curl-token-head's answer
Jar               a cookie jar, made by make-curl-cookie-jar
Multipart         (multipart PART ...), a multipart/form-data body
Part              (NAME SOURCE OPTION ...), one part of a multipart body
Session           a high-level session, made by make-http-session
Retry             a retry policy, made by make-http-retry
Go                the procedure call-with-request-group hands its PROC
Pending           a call a group started, go's answer
Producer          (-> (U Bytevector Eof)), a body made as it is sent
Response          (curl)'s response in (curl)'s entries, (http-client)'s in its own
Condition         a condition, as raise raises it
Void              no useful value
```

Two rules apply to every entry, and no entry repeats them:

- **Loading.** Every name loads libcurl the first time that a program refers
  to the name, before the first line of the program runs. The exceptions are
  the condition types, their predicates and accessors, the reason lists and
  the `libcurl-info` accessors. A libcurl that is refused raises
  `&curl-library-unavailable` at that load, and again at every later
  reference, so a `guard` in the program cannot catch the condition. See
  [TLS and the environment](tls-and-environment.md).
- **Importing.** Each library refuses, with a syntax violation, a Chez that
  is not threaded or that is older than the floor in
  [Requirements](../README.org).

A procedure that waits, for a transfer, a token, a mailbox or the engine,
also refuses to run inside a critical section, with an assertion violation.
Inside a critical section, the wait would delay the garbage collection of
every thread.

## `(curl)`: the libcurl loaded

### `loaded-libcurl`

```text
loaded-libcurl : -> Libcurl-Info
```

Returns the libcurl that this process loaded and accepted, as a report that
the `libcurl-info` accessors read. Raises nothing after the program starts
to run: a refused libcurl raises before that, as described above. See
[TLS and the environment](tls-and-environment.md).

### `libcurl-info?`, `libcurl-info-path`, `libcurl-info-source`, `libcurl-info-version`, `libcurl-info-version-number`, `libcurl-info-features`, `libcurl-info-feature-names`, `libcurl-info-ssl-version`, `libcurl-info-host`

```text
libcurl-info? : Any -> Boolean
libcurl-info-path : Libcurl-Info -> String
libcurl-info-source : Libcurl-Info -> Symbol
libcurl-info-version : Libcurl-Info -> String
libcurl-info-version-number : Libcurl-Info -> Natural
libcurl-info-features : Libcurl-Info -> Natural
libcurl-info-feature-names : Libcurl-Info -> (Listof (U Symbol Positive-Integer))
libcurl-info-ssl-version : Libcurl-Info -> (U String #f)
libcurl-info-host : Libcurl-Info -> (U String #f)
```

The accessors return the parts of the report. The first parts are the file
that was loaded, and where the file was found (`override`,
`guix-environment`, `guix-profile`, `guix-home`, `guix-user-profile`,
`guix-system`, `system` or `macos-system`). The other parts are the version
of libcurl, its version number, its feature bits as a number and as names,
its TLS library and its host. A feature bit with no name is returned as its
number. libcurl reports these values before it starts. On the Apple libcurl,
which has two TLS backends, the TLS library is therefore the first backend,
and the features contain none of the bits of a backend. The accessors load
nothing, so the report of a refusal can be read. Raises an assertion
violation for any value that is not a report; `libcurl-info?` raises
nothing. See [TLS and the environment](tls-and-environment.md).

## `(curl)`: requests

### `make-curl-request`

```text
make-curl-request : String Any ... -> Request
```

`(make-curl-request URL KEY VALUE ...)` makes a request for an `http://` or
`https://` URL, and sends nothing: `curl-submit` runs the request. Each key
may be given one time. A key that is omitted has its default, which is the
libcurl default:

| Key | Type | Default |
|:--|:--|:--|
| `method` | `(U 'get 'head 'post 'put 'patch 'delete)` | `get` |
| `headers` | `Headers` | `()` |
| `body` | `(U Bytevector 'stream Multipart #f)` | `#f` |
| `user-agent` | `(U String #f)`, a non-empty Latin-1 string | `#f` |
| `timeout-ms` | `(U Positive-Integer #f)`, the bound of the complete transfer | `#f` |
| `connect-timeout-ms` | `(U Positive-Integer #f)`, the bound of the connection, including its TLS handshake | `#f` |
| `body-limit` | `(U Natural #f)`, the maximum number of bytes of the response body | `#f` |
| `ca-file` | `(U String #f)`, the only CA file to trust; `#f` is the system store | `#f` |
| `verify` | `Boolean`, whether to check the certificate of the server | `#t` |
| `proxy` | `(U 'environment #f String)`: the proxy that the environment variables specify, no proxy, or this proxy URL | `environment` |
| `stream-buffer` | `(U Positive-Integer #f)`: stream the body of the response through the token, with a buffer of this many bytes | `#f` |
| `body-length` | `(U Natural #f)`, the `Content-Length` of a streamed body | `#f` |
| `http-version` | `(U 'http/1.1 'http/2 'http/2-prior-knowledge #f)` | `#f` |
| `credentials` | `(U (List 'basic String String) (List 'digest String String) (List 'bearer String) #f)` | `#f` |
| `proxy-ca-file` | `(U String #f)`, the only CA file of an `https://` proxy | `#f` |
| `proxy-verify` | `Boolean`, whether to check the certificate of an `https://` proxy | `#t` |
| `cookie-jar` | `(U Jar #f)`, the jar whose cookies the request sends and keeps | `#f` |

The puts of the token supply a body of `stream`. A multipart body is
`(multipart PART ...)`. Each `PART` is `(NAME SOURCE OPTION ...)`. `SOURCE`
is a string, sent as UTF-8; a bytevector; or `(file PATH)`. Each `OPTION` is
`filename STRING` or `type STRING`. A `post`, `put` or `patch` with no body
sends an empty body. Here the URL is only checked to be a string. The URL is
parsed at submit.

Raises an assertion violation for a value of the wrong type or shape, and
`&curl-request-error` for these reasons. The reasons for the keys come
first:

- `unknown-key`, `repeated-key`, `missing-value`: a key that it does not
  accept, a key given twice, or a last key with no value;
- `body-not-allowed`: a body with `get` or `head`;
- `body-length-without-stream`: a `body-length` together with a body that
  does not stream;
- `stream-with-rounds`: a `stream-buffer` together with an `Expect` header
  that contains `100-continue`;
- `not-a-token`, `embedded-nul`, `line-break`, `not-latin-1`,
  `surrounding-whitespace`, `duplicates-field`, `framing-header`,
  `proxy-authorization-header`: a header, or the user agent, that it
  refuses;
- `credentials-bytes`, `credentials-empty`,
  `credentials-beside-authorization`, `digest-with-stream`: credentials that
  it refuses;
- `cookie-beside-jar`: a `Cookie` or `Host` header together with a jar;
- `multipart-content-type`, `multipart-empty`, `part-bytes`, `part-empty`,
  `part-file`: a multipart body that it refuses, including a file part whose
  path is not a regular file;
- `embedded-nul`, `pkcs11-url`: a CA file, or a proxy CA file, that it
  refuses.

See [The low level](low-level.md), and [Errors](errors.md) for
each reason.

### `curl-request-with`

```text
curl-request-with : Request Any ... -> Request
```

Returns a new request: this request, with the given keys replaced and the
other keys kept. A multipart body that is not replaced is kept unchanged,
and its files are not checked again until submit. Its keys:

| Key | Type | Default |
|:--|:--|:--|
| `url` | `String`, the new URL | the value of this request |
| `method`, `headers`, `body`, `user-agent`, `timeout-ms`, `connect-timeout-ms`, `body-limit`, `ca-file`, `verify`, `proxy`, `stream-buffer`, `body-length`, `http-version`, `credentials`, `proxy-ca-file`, `proxy-verify`, `cookie-jar` | as for `make-curl-request` | the value of this request |

Raises an assertion violation for any value that is not a request. Raises
what `make-curl-request` raises, and reports `curl-request-with` as the
procedure. See [The low level](low-level.md).

### `curl-request?`, `curl-request-url`, `curl-request-method`, `curl-request-headers`, `curl-request-body`, `curl-request-user-agent`

```text
curl-request? : Any -> Boolean
curl-request-url : Request -> String
curl-request-method : Request -> (U 'get 'head 'post 'put 'patch 'delete)
curl-request-headers : Request -> Headers
curl-request-body : Request -> (U Bytevector 'stream Multipart #f)
curl-request-user-agent : Request -> (U String #f)
```

Each accessor returns what the request contains for its key. A multipart
body is returned as a copy, with its paths resolved. Raises an assertion
violation for any value that is not a request; `curl-request?` raises
nothing. See [The low level](low-level.md).

### `curl-request-timeout-ms`, `curl-request-connect-timeout-ms`, `curl-request-body-limit`, `curl-request-stream-buffer`, `curl-request-body-length`, `curl-request-http-version`

```text
curl-request-timeout-ms : Request -> (U Positive-Integer #f)
curl-request-connect-timeout-ms : Request -> (U Positive-Integer #f)
curl-request-body-limit : Request -> (U Natural #f)
curl-request-stream-buffer : Request -> (U Positive-Integer #f)
curl-request-body-length : Request -> (U Natural #f)
curl-request-http-version : Request -> (U 'http/1.1 'http/2 'http/2-prior-knowledge #f)
```

Each accessor returns what the request contains for its key. Raises an
assertion violation for any value that is not a request. See
[The low level](low-level.md) and
[Choosing the HTTP version](http-version.md).

### `curl-request-ca-file`, `curl-request-verify`, `curl-request-proxy`, `curl-request-proxy-ca-file`, `curl-request-proxy-verify`, `curl-request-credentials`, `curl-request-cookie-jar`

```text
curl-request-ca-file : Request -> (U String #f)
curl-request-verify : Request -> Boolean
curl-request-proxy : Request -> (U 'environment #f String)
curl-request-proxy-ca-file : Request -> (U String #f)
curl-request-proxy-verify : Request -> Boolean
curl-request-credentials : Request -> (U (List 'basic String String) (List 'digest String String) (List 'bearer String) #f)
curl-request-cookie-jar : Request -> (U Jar #f)
```

Each accessor returns what the request contains for its key. A proxy URL,
the proxy CA file and the credentials are returned as new copies, so a
change to a copy changes no request. Raises an assertion violation for any
value that is not a request. See [Auth and proxies](auth-and-proxies.md) and
[TLS and the environment](tls-and-environment.md).

## `(curl)`: URLs

### `curl-url-part`

```text
curl-url-part : String Symbol -> (U String Natural #f)
```

`(curl-url-part URL PART)` returns one part of the URL, as libcurl parses
it. `PART` is `url`, for the complete URL; or `scheme`, `user`, `password`,
`host`, `path`, `query`, `fragment` or `zoneid`, which return a string, or
`#f` when the URL has no such part; or `port`, which returns a number, the
default port of the scheme when the URL contains no port. Raises an
assertion violation for a URL that is not a string, or a part that it does
not know. Raises `&curl-url-error` in these cases: for a URL that libcurl
refuses, with the name of the libcurl code as the reason; for a URL that
contains U+0000, with reason `embedded-nul`; for a URL of more than
8,000,000 characters, with reason `malformed-input`; and for a result whose
bytes are not UTF-8, with reason `not-utf-8`. See
[The low level](low-level.md).

### `curl-url-append-query`

```text
curl-url-append-query : String String -> String
```

`(curl-url-append-query URL PART)` returns the URL with `PART`, already
encoded, added to its query. A `&` is added first, unless the query is empty
or ends in `&`. The fragment is kept. Raises an assertion violation for a
URL or a part that is not a string. Raises `&curl-url-error` as
`curl-url-part` does, and also with reason `query-not-kept` for a part that
would not be returned as written, which is a part that contains `#`. See
[The low level](low-level.md).

### `curl-url-resolve`

```text
curl-url-resolve : String (U String Bytevector) -> String
```

`(curl-url-resolve BASE REFERENCE)` returns the reference resolved against
the base URL, as a browser follows a link. A string is sent as UTF-8. In a
bytevector, such as the bytes of a `Location` header, each byte at or below
0x20, the byte 0x7F, and each byte above 0x7F is encoded as `%XX` first.
Raises an assertion violation for a base that is not a string, or a
reference that is not a string or a bytevector. Raises `&curl-url-error` as
`curl-url-part` does, including reason `embedded-nul` for a bytevector that
contains 0x00. See [The low level](low-level.md).

### `curl-url-with-fragment`

```text
curl-url-with-fragment : String (U String Bytevector #f) -> String
```

`(curl-url-with-fragment URL FRAGMENT)` returns the URL with its fragment
replaced, or cleared by `#f` or `""`. A bytevector is encoded as
`curl-url-resolve` encodes a bytevector, and a string is used as written.
Raises an assertion violation for a URL that is not a string, or a fragment
that is not a string, a bytevector or `#f`. Raises `&curl-url-error` as
`curl-url-part` does, including reason `embedded-nul` for a bytevector that
contains 0x00. See [The low level](low-level.md).

## `(curl)`: engines

### `make-curl-engine`, `curl-engine?`

```text
make-curl-engine : -> Engine
curl-engine? : Any -> Boolean
```

Returns a new engine: a separate thread that runs every transfer submitted
to it, many at the same time. Stop the engine with `curl-engine-stop`.
Raises an assertion violation inside a critical section, and
`&curl-engine-error` with reason `failed` when the thread of the engine
cannot make a libcurl multi handle; `curl-engine?` raises nothing.
See [The low level](low-level.md).

### `curl-engine-stop`

```text
curl-engine-stop : Engine -> Void
```

Ends every transfer of the engine as stopped, frees everything that the
engine owns, and returns after the thread of the engine has ended. A second
stop returns immediately. Raises an assertion violation for any value that
is not an engine, or inside a critical section. See
[The low level](low-level.md).

### `curl-submit`

```text
curl-submit : Engine Request [(U Mailbox #f) [(U (Token -> Any) #f)]] -> Token
```

Queues the request on the engine, and returns its token immediately. With a
mailbox, the token goes to the mailbox when the token is done. With a
callback too, a delivery from the mailbox calls the callback with the token.
The request is copied, and the copy is checked on this thread.

Raises an assertion violation for an argument that is not an engine, a
request, a mailbox or a procedure in its position, and for a callback
without a mailbox. Raises what `make-curl-request` raises, because its
checks run again on the copy. Raises `&curl-url-error` for the URL, as
`curl-url-part` does, and with reason `scheme-not-http` for a scheme other
than `http` or `https`. Raises `&curl-engine-error` with reason `stopped`
for a stopped engine, and the failure of a failed engine. Raises
`&curl-request-error` for these reasons:

- `environment-override`, `keychain-fallback`: a CA file that the
  environment, or the Apple TLS library, would replace or add to;
- `proxy-url`, `proxy-scheme`, `proxy-url-parts`, `credentials-bytes`,
  `credentials-empty`: a proxy URL that it refuses; the refusal reports the
  field, never the URL;
- `https-proxy-unsupported`, `proxy-tls-without-https-proxy`,
  `proxy-tls-in-tls`, `prior-knowledge-through-proxy`: a proxy setting that
  this libcurl, or this proxy, cannot support;
- `prior-knowledge-over-https`: `http/2-prior-knowledge` with an `https://`
  URL;
- `credentials-beside-userinfo`: credentials together with a URL that
  contains a user or a password;
- `multipart-unsupported`, `part-file`: a multipart body that this libcurl
  cannot send, or a file part that is not a regular file at the submit;
- `cookie-jar-engine`, `cookie-jar-closed`: a jar of another engine, or a
  closed jar.

See [The low level](low-level.md).

### `curl-request-check`

```text
curl-request-check : Request -> Void
```

Runs the checks that `curl-submit` makes of a request, on this thread, and
queues nothing. A batch can therefore be checked before any request of the
batch is sent. A submit still checks its own copy, and the state of an
engine can still refuse the request. Raises an assertion violation for any
value that is not a request. Raises what `curl-submit` raises for the
request and its URL, with `curl-request-check` reported as the procedure,
and never the refusal of an engine or of a jar. See
[The low level](low-level.md).

## `(curl)`: tokens and responses

### `curl-token?`, `curl-token-await`

```text
curl-token? : Any -> Boolean
curl-token-await : Token -> Response
```

Waits for the transfer to end, and returns its response, whatever the
status: a 404 is a response too. Any thread may await a token, any number
of times. Raises an assertion violation for any value that is not a token.
Raises the condition that the transfer ended with: `&curl-transfer-error`,
or one of its classes, for a transfer that failed, was cancelled or was
stopped; `&curl-engine-error` with reason `failed` when its engine failed;
and `&curl-request-error` with reason `cookie-jar-closed` or
`cookie-jar-engine` for a jar that was closed after the submit.
`curl-token?` raises nothing. See [The low level](low-level.md).

### `curl-token-wait`

```text
curl-token-wait : Token Natural -> Boolean
```

Returns whether the transfer ends within that many milliseconds. The
transfer continues in both cases. Raises an assertion violation for any
value that is not a token, or a wait that is not a natural number. See
[The low level](low-level.md).

### `curl-token-cancel`

```text
curl-token-cancel : Token -> Void
```

Ends the transfer as cancelled, and returns immediately. A transfer that has
already ended keeps its outcome. Raises an assertion violation for any value
that is not a token. See [The low level](low-level.md).

### `curl-token-done?`, `curl-token-outcome`

```text
curl-token-done? : Token -> Boolean
curl-token-outcome : Token -> (U Response Condition #f)
```

`curl-token-done?` returns whether the transfer has ended.
`curl-token-outcome` returns the response, or the condition that
`curl-token-await` would raise, as a value. It returns `#f` before the
transfer has ended. Neither procedure waits. Raises an assertion violation
for any value that is not a token. See [The low level](low-level.md).

### `curl-response?`, `curl-response-status`, `curl-response-http-version`, `curl-response-effective-url`, `curl-response-headers`, `curl-response-body`, `curl-response-timings`

```text
curl-response? : Any -> Boolean
curl-response-status : Response -> Integer
curl-response-http-version : Response -> (U 'http/1.0 'http/1.1 'http/2 'http/3 Integer #f)
curl-response-effective-url : Response -> (U String #f)
curl-response-headers : Response -> Headers
curl-response-body : Response -> (U Bytevector #f)
curl-response-timings : Response -> (Listof (Pairof Symbol Natural))
```

The accessors return the parts of the response of a transfer: its status,
its HTTP version, its URL, its headers in the order of libcurl, and its
body, which is `#f` for a response that streamed. The timings are
`name-lookup`, `connect`, `tls-handshake`, `first-byte` and `total`, each in
microseconds from the start, with 0 for a phase that was skipped. The URL
is the effective URL that libcurl reports. Before libcurl 8.23.0, the
effective URL contains the user and the password of the request URL; see
[What varies by libcurl](libcurl-versions.md#responses-and-requests).
Raises an assertion violation for any value that is not a response;
`curl-response?` raises nothing. See [The low level](low-level.md).

## `(curl)`: mailboxes

### `make-curl-mailbox`, `curl-mailbox?`

```text
make-curl-mailbox : -> Mailbox
curl-mailbox? : Any -> Boolean
```

Returns an empty mailbox, which collects finished tokens from any number of
engines, oldest first. Raises nothing. See [The low level](low-level.md).

### `curl-mailbox-take`

```text
curl-mailbox-take : Mailbox Natural -> (U Token #f)
```

Removes and returns the next finished token. Waits up to that many
milliseconds, and returns `#f` when no token finishes in that time. It calls
no callback. Raises an assertion violation for any value that is not a
mailbox, or a wait that is not a natural number. See
[The low level](low-level.md).

### `curl-mailbox-deliver`

```text
curl-mailbox-deliver : Mailbox Natural -> (U Token #f)
```

Takes a token as `curl-mailbox-take` does, and then calls the callback of
the token, if the token has one, with the token, on this thread. Raises what
`curl-mailbox-take` raises, and whatever the callback raises. See
[The low level](low-level.md).

## `(curl)`: streamed responses

### `curl-token-head-wait`

```text
curl-token-head-wait : Token Natural -> Boolean
```

Returns whether the final head has arrived, or the transfer has ended,
within that many milliseconds. Raises an assertion violation for any value
that is not a token whose request streams its response, or a wait that is
not a natural number. See [Streams](streams.md).

### `curl-token-head`, `curl-head?`, `curl-head-status`, `curl-head-http-version`, `curl-head-headers`, `curl-head-body-asked?`

```text
curl-token-head : Token -> (U Head #f)
curl-head? : Any -> Boolean
curl-head-status : Head -> Integer
curl-head-http-version : Head -> (U 'http/1.0 'http/1.1 'http/2 'http/3 Integer #f)
curl-head-headers : Head -> Headers
curl-head-body-asked? : Head -> Boolean
```

`curl-token-head` returns the final head, after it has arrived, without
waiting. A 1xx head and the head of a proxy are skipped. The status, the
version and the headers of a head are read as those of a response are.
`curl-head-body-asked?` returns whether libcurl had asked for a streamed
request body by that time. Raises an assertion violation for an argument
that is not a token whose request streams its response, or that is not a
head; `curl-head?` raises nothing. See [Streams](streams.md).

### `curl-token-next-piece`

```text
curl-token-next-piece : Token Natural -> (U Bytevector Eof #f)
```

Returns the next piece of the body, which the caller may keep. Returns the
eof object after every piece is taken and the transfer has ended, however
the transfer ended. Returns `#f` when that many milliseconds pass first.
Raises an assertion violation for any value that is not a token whose
request streams its response, or a wait that is not a natural number. See
[Streams](streams.md).

### `curl-token-body-port`

```text
curl-token-body-port : Token -> Binary-Input-Port
```

Returns a binary input port over the body as it arrives. The port is made
one time per token. Read and close the port on the thread that made it.
Closing the port cancels the transfer. At the end, the port returns the eof
object for a response, and raises the failure for a transfer that failed, on
every read. Raises an assertion violation for any value that is not a token
whose request streams its response, or for a second port. The reads of the
port raise the failure of the transfer. A read that needs more bytes, or a
close, from another thread raises `&curl-wrong-thread`. See
[Streams](streams.md).

## `(curl)`: streamed request bodies

### `curl-token-room-wait`

```text
curl-token-room-wait : Token Natural -> (U #t #f 'done)
```

Returns `#t` after libcurl has asked for the body and the buffer has room;
`done` after the transfer has ended; or `#f` when that many milliseconds
pass first. Raises an assertion violation for any value that is not a token
whose request streams its body, or a wait that is not a natural number. See
[Streams](streams.md).

### `curl-token-put-piece!`

```text
curl-token-put-piece! : Token Bytevector [Natural] -> (U #t #f 'done)
```

Copies the piece, of one byte or more, into the buffer of the body. Waits
while the buffer is full, for at most that many milliseconds when a wait is
given. Returns `#t` after the piece is accepted, `#f` when the milliseconds
pass, and `done` after the transfer has ended. Raises an assertion violation
for any value that is not a token whose request streams its body, a piece
that is not a bytevector of one byte or more, a wait that is not a natural
number, or a put after the end of the body. Raises `&curl-request-error`
with reason `body-length-mismatch` for a piece past the `body-length`, which
also fails the transfer. See [Streams](streams.md).

### `curl-token-end-body!`

```text
curl-token-end-body! : Token -> Void
```

Ends the body. A second end, or an end after the transfer has ended, does
nothing. An end before the `body-length` fails the transfer with reason
`body-length-mismatch`. Raises an assertion violation for any value that is
not a token whose request streams its body. See [Streams](streams.md).

### `curl-token-body-count`

```text
curl-token-body-count : Token -> Natural
```

Returns the number of bytes that the puts have passed to the buffer so far.
Raises an assertion violation for any value that is not a token whose
request streams its body. See [Streams](streams.md).

## `(curl)`: cookie jars

### `make-curl-cookie-jar`, `curl-cookie-jar?`

```text
make-curl-cookie-jar : Engine -> Jar
curl-cookie-jar? : Any -> Boolean
```

Returns a new, empty jar on the engine, for the `cookie-jar` key of a
request. Each jar procedure waits for the engine to do the work, with no
bound. Raises an assertion violation for any value that is not an engine.
Raises `&curl-engine-error` with reason `stopped`, or the failure of the
engine, for an engine that is stopping, stopped or failed. Raises the Chez
condition `&error`, not a chez-curl condition, when libcurl refuses to make
the jar. `curl-cookie-jar?` raises nothing. See [Cookies](cookies.md).

### `curl-cookie-jar-cookies`

```text
curl-cookie-jar-cookies : Jar -> (Listof String)
```

Returns the cookies of the jar, as Netscape lines: `DOMAIN TAILMATCH PATH
SECURE EXPIRY NAME VALUE`, tab-separated, one character per byte. The lines
are in the order of libcurl, which changes, so sort the lines before you
compare them. What some libcurl versions list varies by version.
Raises an assertion violation for any value that is not a jar. Raises
`&curl-engine-error` as `make-curl-cookie-jar` does. Raises
`&curl-request-error` with reason `cookie-jar-closed` for a closed jar.
Raises the Chez condition `&error` when libcurl refuses the read. See
[Cookies](cookies.md) and [What varies by libcurl](libcurl-versions.md).

### `curl-cookie-jar-load!`

```text
curl-cookie-jar-load! : Jar (Listof String) -> Void
```

Loads the lines, in order, after every line is checked. Each line must be in
the form that `curl-cookie-jar-cookies` writes. Raises an assertion
violation for any value that is not a jar, or lines that are not a list of
strings. Raises `&curl-request-error` with reason `cookie-line` for a line
that is not in that form: the condition reports the index of the line from
0, never its text, and nothing is loaded. Raises `&curl-engine-error` as
`make-curl-cookie-jar` does. Raises `&curl-request-error` with reason
`cookie-jar-closed` for a closed jar. Raises the Chez condition `&error`
when libcurl refuses a line: the lines before that line are loaded. See
[Cookies](cookies.md).

### `curl-cookie-jar-close!`

```text
curl-cookie-jar-close! : Jar -> Void
```

Closes the jar. The jar is freed immediately, or after the last transfer
that uses it ends. A later submit with the jar, a later read and a later
load are refused. A second close does nothing. Raises an assertion violation
for any value that is not a jar, and `&curl-engine-error` as
`make-curl-cookie-jar` does. See [Cookies](cookies.md).

## `(curl)`: conditions

Each condition type below is a `&curl-error`, which is an `&error`. The
accessors of a type raise an assertion violation for a value of another
kind. The violation reports the value by its kind, never the value itself.

### `&curl-error`, `curl-error?`

```text
curl-error? : Any -> Boolean
```

`&curl-error` is the base of every chez-curl condition type except
`&http-exchange`, including the types of the high level. Raises nothing. See
[Errors](errors.md).

### `&curl-library-unavailable`, `curl-library-unavailable?`, `curl-library-unavailable-reason`, `curl-library-unavailable-path`, `curl-library-unavailable-source`, `curl-library-unavailable-detail`, `curl-library-unavailable-candidates`, `curl-library-unavailable-library`, `curl-library-unavailable-reasons`

```text
curl-library-unavailable? : Any -> Boolean
curl-library-unavailable-reason : &curl-library-unavailable -> Symbol
curl-library-unavailable-path : &curl-library-unavailable -> (U String #f)
curl-library-unavailable-source : &curl-library-unavailable -> (U Symbol #f)
curl-library-unavailable-detail : &curl-library-unavailable -> Any
curl-library-unavailable-candidates : &curl-library-unavailable -> (Listof String)
curl-library-unavailable-library : &curl-library-unavailable -> (U Libcurl-Info #f)
curl-library-unavailable-reasons : (Listof Symbol)
```

libcurl was refused. The accessors return the reason, the file, where the
file was found, a detail that depends on the reason, every path that was
tried, and the report of the library when the report was read. The reasons
are `invalid-override`, `not-found`, `load-failed`, `below-floor`, `no-ssl`
and `missing-api`. Raises an assertion violation, from an accessor, for a
value of another kind. See [Errors](errors.md) and
[TLS and the environment](tls-and-environment.md).

### `&curl-wrong-thread`, `curl-wrong-thread?`, `curl-wrong-thread-who`, `curl-wrong-thread-expected`, `curl-wrong-thread-actual`

```text
curl-wrong-thread? : Any -> Boolean
curl-wrong-thread-who : &curl-wrong-thread -> Symbol
curl-wrong-thread-expected : &curl-wrong-thread -> Integer
curl-wrong-thread-actual : &curl-wrong-thread -> Integer
```

An object was used on a thread that is not its own thread. A caller gets
this condition from the body port of a token, when the port is read or
closed on a thread other than the thread that made it. The condition carries
the name of the procedure that refused, and the ids of the two threads. Raises an
assertion violation, from an accessor, for a value of another kind. See
[Errors](errors.md).

### `&curl-embedded-nul`, `curl-embedded-nul?`, `curl-embedded-nul-string`

```text
curl-embedded-nul? : Any -> Boolean
curl-embedded-nul-string : &curl-embedded-nul -> String
```

`&curl-embedded-nul` is for a string that C would read short, because the
string contains U+0000. The checks of the request and of the URL refuse such
a string first, as `&curl-request-error` or `&curl-url-error` with reason
`embedded-nul`. Raises an assertion violation, from an accessor, for a value
of another kind. See [Errors](errors.md).

### `&curl-url-error`, `curl-url-error?`, `curl-url-error-input`, `curl-url-error-reason`, `curl-url-error-code`, `curl-url-error-message`

```text
curl-url-error? : Any -> Boolean
curl-url-error-input : &curl-url-error -> String
curl-url-error-reason : &curl-url-error -> (U Symbol #f)
curl-url-error-code : &curl-url-error -> (U Integer #f)
curl-url-error-message : &curl-url-error -> (U String #f)
```

A URL was refused. The accessors return the refused text, the reason, and
the libcurl code and message when libcurl made the refusal. The reason is
the name of the libcurl code, `#f` for a code newer than the codes of the
floor version, or a chez-curl reason: `scheme-not-http`, `embedded-nul`,
`not-utf-8` or `query-not-kept`. Raises an assertion violation, from an
accessor, for a value of another kind. See [Errors](errors.md).

### `&curl-request-error`, `curl-request-error?`, `curl-request-error-field`, `curl-request-error-value`, `curl-request-error-reason`, `curl-request-error-reasons`

```text
curl-request-error? : Any -> Boolean
curl-request-error-field : &curl-request-error -> Symbol
curl-request-error-value : &curl-request-error -> Any
curl-request-error-reason : &curl-request-error -> Symbol
curl-request-error-reasons : (Listof Symbol)
```

A key or a field of a request was refused. The accessors return the key or
field, its value, and the reason. A value that could contain a secret is
reported only by its field. The reasons are:
`embedded-nul`, `line-break`, `not-latin-1`, `not-a-token`,
`surrounding-whitespace`, `duplicates-field`, `framing-header`,
`owned-option`, `unsupported-type`, `unknown-option`, `repeated-option`,
`unknown-key`, `repeated-key`, `missing-value`, `body-not-allowed`,
`pkcs11-url`, `environment-override`, `keychain-fallback`,
`stream-with-rounds`, `body-length-without-stream`, `body-length-mismatch`,
`prior-knowledge-over-https`, `credentials-bytes`, `credentials-empty`,
`credentials-beside-userinfo`, `credentials-beside-authorization`,
`digest-with-stream`, `prior-knowledge-through-proxy`, `proxy-url`,
`proxy-scheme`, `proxy-url-parts`, `proxy-authorization-header`,
`proxy-tls-without-https-proxy`, `proxy-tls-in-tls`,
`https-proxy-unsupported`, `cookie-line`, `cookie-jar-engine`,
`cookie-jar-closed`, `cookie-beside-jar`, `part-bytes`, `part-empty`,
`multipart-empty`, `multipart-content-type`, `part-file`,
`multipart-unsupported`. Raises an assertion violation, from an accessor,
for a value of another kind. See [Errors](errors.md).

### `&curl-transfer-error`, `curl-transfer-error?`, `curl-transfer-error-reason`, `curl-transfer-error-code`, `curl-transfer-error-option`, `curl-transfer-error-strerror`, `curl-transfer-error-error-buffer`, `curl-transfer-error-recorded`, `curl-transfer-error-request-size`, `curl-transfer-error-connect-code`, `curl-transfer-error-reasons`

```text
curl-transfer-error? : Any -> Boolean
curl-transfer-error-reason : &curl-transfer-error -> Symbol
curl-transfer-error-code : &curl-transfer-error -> (U Integer #f)
curl-transfer-error-option : &curl-transfer-error -> (U String #f)
curl-transfer-error-strerror : &curl-transfer-error -> (U String #f)
curl-transfer-error-error-buffer : &curl-transfer-error -> (U String #f)
curl-transfer-error-recorded : &curl-transfer-error -> Any
curl-transfer-error-request-size : &curl-transfer-error -> (U Natural #f)
curl-transfer-error-connect-code : &curl-transfer-error -> (U Positive-Integer #f)
curl-transfer-error-reasons : (Listof Symbol)
```

A transfer failed. The accessors return the reason; the libcurl code, the
option that libcurl refused, and the two libcurl texts about the failure;
what a callback raised; the bytes of the request that were sent; and the
status with which a proxy refused a tunnel. The request size is 0 when no
byte was sent. It is `#f` when the number is unknown, as for a transfer that
was cancelled or stopped, and on libcurl 8.7.0 and 8.7.1. The reasons are
`perform-failed`, `body-limit`,
`callback-raised`, `setopt-failed`, `unknown-option`, `no-handle`,
`cancelled`, `stopped`, `pause-failed`, `body-length-mismatch`,
`body-not-replayable`, `header-limit`, `part-file` and `mime-failed`. Raises
an assertion violation, from an accessor, for a value of another kind.
See [Errors](errors.md).

### `&curl-timeout`, `curl-timeout?`

```text
curl-timeout? : Any -> Boolean
```

`&curl-timeout` is a `&curl-transfer-error` with reason `perform-failed`,
for the libcurl code 28: a bound passed. Raises nothing. See
[Errors](errors.md).

### `&curl-connect-error`, `curl-connect-error?`

```text
curl-connect-error? : Any -> Boolean
```

`&curl-connect-error` is a `&curl-transfer-error` with reason
`perform-failed`, for the libcurl codes 5, 6, 7, 45, 96 and 97: no
connection was made. Raises nothing. See [Errors](errors.md).

### `&curl-send-receive-error`, `curl-send-receive-error?`

```text
curl-send-receive-error? : Any -> Boolean
```

`&curl-send-receive-error` is a `&curl-transfer-error` with reason
`perform-failed`, for the libcurl codes 18, 52, 55 and 56: the connection
failed while sending or receiving. Raises nothing. See [Errors](errors.md).

### `&curl-tls-error`, `curl-tls-error?`

```text
curl-tls-error? : Any -> Boolean
```

`&curl-tls-error` is a `&curl-transfer-error` with reason `perform-failed`,
for the libcurl codes 35, 53, 54, 58, 59, 60, 64, 66, 77, 80, 82, 83, 90,
91, 98 and 101: TLS failed. Raises nothing. See [Errors](errors.md).

### `&curl-protocol-error`, `curl-protocol-error?`

```text
curl-protocol-error? : Any -> Boolean
```

`&curl-protocol-error` is a `&curl-transfer-error` with reason
`perform-failed`, for the libcurl codes 1, 8, 16, 61, 92 and 95: the
response of the server broke the rules of HTTP. Raises nothing. See
[Errors](errors.md).

### `&curl-too-large`, `curl-too-large?`

```text
curl-too-large? : Any -> Boolean
```

`&curl-too-large` is a `&curl-transfer-error` for something that is too
large: the libcurl codes 63 and 100, with reason `perform-failed`; a body
past the `body-limit`, with reason `body-limit`; and response headers past
the cap, with reason `header-limit`. A `body-limit` below a declared
`Content-Length` fails with the libcurl code 63, before any byte of the body
arrives. Raises nothing. See [Errors](errors.md).

### `&curl-engine-error`, `curl-engine-error?`, `curl-engine-error-reason`, `curl-engine-error-condition`, `curl-engine-error-reasons`

```text
curl-engine-error? : Any -> Boolean
curl-engine-error-reason : &curl-engine-error -> Symbol
curl-engine-error-condition : &curl-engine-error -> Any
curl-engine-error-reasons : (Listof Symbol)
```

An engine stopped or failed. For `failed`, `curl-engine-error-condition`
returns what was raised inside the engine. The reasons are `stopped` and
`failed`. Raises an assertion violation, from an accessor, for a value of
another kind. See [Errors](errors.md).

## `(curl unsupported)`: the hatch

### `curl-request-with-options`

```text
curl-request-with-options : Request (Listof (Pairof String Any)) -> Request
```

`(curl-request-with-options REQUEST ((NAME . VALUE) ...))` returns a new
request that also sets libcurl options that chez-curl does not wrap. An
option is given by its name, without `CURLOPT_`, in any letter case. The
engine sets these options last. A value is an exact integer, a string, a
list of strings, or a bytevector, depending on the type of the option.
Nothing in this library is promised to stay the same. Raises an assertion
violation for any value that is not a request, options that are not a list
of pairs, or a value of the wrong shape or range. Raises
`&curl-request-error` with field `options` for a name or a string that it
refuses, with reason `unknown-option`, `owned-option`, `unsupported-type`,
`repeated-option`, `embedded-nul` or `line-break`. A value that libcurl
refuses fails the transfer with reason `setopt-failed`. See
[The hatch](hatch.md).

## `(http-client)`: sessions

### `make-http-session`

```text
make-http-session : Any ... -> Session
```

`(make-http-session KEY VALUE ...)` returns a session: one engine, and the
defaults that its calls share. Each key may be given one time:

| Key | Type | Default |
|:--|:--|:--|
| `headers`, `user-agent`, `timeout-ms`, `connect-timeout-ms`, `body-limit`, `ca-file`, `verify`, `proxy`, `http-version`, `credentials`, `proxy-ca-file`, `proxy-verify` | as for `make-curl-request` | the default of `make-curl-request` |
| `redirects` | `(U Natural #f)`, the maximum number of redirects that a call follows; `#f` follows none | `20` |
| `allow-downgrade` | `Boolean`, whether a redirect from `https` to `http` is followed | `#f` |
| `retry` | `(U Retry #f)`, the policy by which a call retries | `#f` |
| `cookies` | `Boolean`, whether the session keeps cookies, in a jar of the session | `#f` |

Close the session with `http-session-close`, or use
`call-with-http-session`. Raises these conditions, in this order:
`&http-request-error` for `unknown-key`, `repeated-key` and `missing-value`,
then for `not-a-redirect-count`, `not-a-boolean` and `not-a-retry-policy`;
then what
`make-curl-request` raises for its keys; then what `make-curl-engine`
raises; and, with `cookies`, what `make-curl-cookie-jar` raises, and
`&curl-request-error` with reason `cookie-beside-jar` for a `Cookie` or
`Host` header. A refusal leaves no engine running. See
[The high level](high-level.md).

### `http-session?`

```text
http-session? : Any -> Boolean
```

Returns whether the value is a session. Raises nothing. See
[The high level](high-level.md).

### `http-session-close`

```text
http-session-close : Session -> Void
```

Stops the engine of the session: each call in flight ends as stopped, and a
later call raises `&curl-engine-error` with reason `stopped`. A second close
returns. Raises an assertion violation for any value that is not a session.
See [The high level](high-level.md).

### `call-with-http-session`

```text
call-with-http-session : Any ... (Session -> Any) -> Any
```

`(call-with-http-session KEY VALUE ... PROC)` makes a session from the
keys, calls `PROC` with the session, and closes the session when `PROC`
returns or escapes. Raises an assertion violation for a last argument that
is not a procedure. Raises what `make-http-session` raises. Raises whatever
`PROC` raises, after the session is closed. See
[The high level](high-level.md).

## `(http-client)`: cookies

### `http-session-cookies`

```text
http-session-cookies : Session -> (Listof String)
```

Returns the cookies of the session, as `curl-cookie-jar-cookies` reads them.
Raises an assertion violation for any value that is not a session, or a
session made without `cookies`. Raises what `curl-cookie-jar-cookies`
raises, including `&curl-engine-error` with reason `stopped` for a closed
session. See [Cookies](cookies.md).

### `http-session-load-cookies!`

```text
http-session-load-cookies! : Session (Listof String) -> Void
```

Loads the lines into the jar of the session, as `curl-cookie-jar-load!`
does. Raises an assertion violation for any value that is not a session, or
a session made without `cookies`. Raises what `curl-cookie-jar-load!`
raises, including `cookie-line` and, for a closed session,
`&curl-engine-error` with reason `stopped`. See [Cookies](cookies.md).

## `(http-client)`: requests

### `http-request`

```text
http-request : Session Symbol String Any ... -> Response
```

`(http-request SESSION METHOD URL KEY VALUE ...)` makes one call. `METHOD`
is one of `get`, `head`, `post`, `put`, `patch` and `delete`, and the URL is
an `http` or `https` URL. The call blocks until the response arrives, and
returns the response whatever the status. It follows redirects and retries
as the session specifies. Its keys:

| Key | Type | Default |
|:--|:--|:--|
| `headers`, `user-agent`, `timeout-ms`, `connect-timeout-ms`, `body-limit`, `ca-file`, `verify`, `proxy`, `http-version`, `credentials`, `proxy-ca-file`, `proxy-verify`, `redirects`, `allow-downgrade`, `retry` | as for `make-http-session` | the value of the session |
| `body` | `(U Bytevector String Producer)`: bytes, a string sent as UTF-8, or a producer | none |
| `form` | `(Listof (Pairof String String))`, sent as `application/x-www-form-urlencoded` | none |
| `params` | `(Listof (Pairof String String))`, encoded and added to the query of the URL | none |
| `body-length` | `(U Natural #f)`, the `Content-Length` of a producer; `#f` sends the body chunked | `#f` |
| `multipart` | `(Listof Part)`, the parts of a `multipart/form-data` body | none |

A producer is called when libcurl asks, and the body of a producer is sent
at most one time. `timeout-ms` bounds the complete call, including every
redirect and retry. Every condition that the call raises carries
`&http-exchange`, the context of the call.

Raises an assertion violation for any value that is not a session, for a
call inside a critical section, or for a value from a producer that is
neither a bytevector of one byte or more nor the eof object. Raises
`&http-request-error` for `unknown-key`,
`repeated-key`, `missing-value`, `not-a-body`, `not-name-value-pairs`,
`not-a-redirect-count`, `not-a-boolean`, `not-a-retry-policy`,
`body-and-form`, `multipart-beside-body` and `body-not-allowed`, and for
`body-length-mismatch` when a piece of a producer goes past its
`body-length`. Raises what `make-curl-request` and `curl-submit` raise, for
the call and for each hop. Raises `&curl-url-error` for the URL with the
params added. Raises the condition that each transfer ended with, as
`curl-token-await` does. Raises `&http-timeout` when the `timeout-ms`
passes, together with `&curl-timeout` when the libcurl code 28 was the
bound. Raises `&http-redirect-error` for a redirect that it does not follow.
See [The high level](high-level.md) and
[Redirects and retries](redirects-and-retries.md).

### `http-get`, `http-head`, `http-post`, `http-put`, `http-patch`, `http-delete`

```text
http-get : Session String Any ... -> Response
http-head : Session String Any ... -> Response
http-post : Session String Any ... -> Response
http-put : Session String Any ... -> Response
http-patch : Session String Any ... -> Response
http-delete : Session String Any ... -> Response
```

Each procedure is `http-request` with the method in its name:
`(http-get SESSION URL KEY VALUE ...)`. Raises what `http-request` raises.
See [The high level](high-level.md).

## `(http-client)`: responses

### `http-response?`, `http-response-status`, `http-response-http-version`, `http-response-url`, `http-response-headers`, `http-response-body`, `http-response-timings`, `http-response-history`

```text
http-response? : Any -> Boolean
http-response-status : Response -> Integer
http-response-http-version : Response -> (U 'http/1.0 'http/1.1 'http/2 'http/3 Integer #f)
http-response-url : Response -> String
http-response-headers : Response -> Headers
http-response-body : Response -> (U Bytevector #f)
http-response-timings : Response -> (U (Listof (Pairof Symbol Natural)) #f)
http-response-history : Response -> (Listof Response)
```

The accessors return the parts of the response of a call: its status, its
version, the URL that its last request asked for, its headers and its body;
its timings, as `curl-response-timings` returns them; and the redirects that
the call followed, oldest first. The body and the timings are `#f` for a
streamed response, and for a hop that was cancelled at its head. Raises
an assertion violation for any value that is not a response;
`http-response?` raises nothing. See [The high level](high-level.md).

### `http-response-header`

```text
http-response-header : Response String -> (U String #f)
```

Returns the first header of that name, in any A to Z letter case, or `#f`.
Raises an assertion violation for any value that is not a response, or a
name that is not a string. See [The high level](high-level.md) and
[Headers and JSON](headers-and-json.md).

### `http-response-text`

```text
http-response-text : Response -> String
```

Returns the body as UTF-8 text: U+FFFD replaces a malformed sequence, a
leading byte-order mark is dropped, and no charset is read. Raises an
assertion violation for any value that is not a response, or a response
whose body is `#f`. See [The high level](high-level.md).

## `(http-client)`: streams

### `call-with-response-port`

```text
call-with-response-port : Session Symbol String Any ... (Response Binary-Input-Port -> Any ...) -> Any ...
```

`(call-with-response-port SESSION METHOD URL KEY VALUE ... PROC)` makes the
call as `http-request` does. It then calls `PROC` with the final response
and a port over the body of the response as the body arrives, and returns
the values of `PROC`. When `PROC` returns or escapes, the port is closed and
the transfer is cancelled. Its keys:

| Key | Type | Default |
|:--|:--|:--|
| `headers`, `user-agent`, `timeout-ms`, `connect-timeout-ms`, `body-limit`, `ca-file`, `verify`, `proxy`, `http-version`, `credentials`, `proxy-ca-file`, `proxy-verify`, `redirects`, `allow-downgrade`, `retry`, `body`, `form`, `params`, `body-length`, `multipart` | as for `http-request` | as for `http-request` |
| `stream-buffer` | `Positive-Integer`, the number of bytes of the body that it buffers | `65536` |

Raises an assertion violation for a last argument that is not a procedure,
before anything else, and for a `stream-buffer` of `#f`. Raises what
`http-request` raises. The reads of the port raise the failure of the
transfer, with `&http-exchange`, and with `&http-timeout` when the bound
passed. A read from another thread, or from the producer, raises an
assertion violation. See [Streams](streams.md).

## `(http-client)`: retries

### `make-http-retry`

```text
make-http-retry : Any ... -> Retry
```

`(make-http-retry KEY VALUE ...)` returns a retry policy, which is only
data, for the `retry` key of a session or of a call. Each key may be given
one time:

| Key | Type | Default |
|:--|:--|:--|
| `attempts` | `Positive-Integer`, the transfers per step, including the first transfer | `3` |
| `backoff-ms` | `Natural`, the wait before the first retry; the wait doubles for each later retry | `200` |
| `max-backoff-ms` | `Natural`, the maximum of a wait, or of a `Retry-After` | `10000` |
| `jitter` | `Boolean`: `#t` waits a random share of the backoff | `#t` |
| `statuses` | `(Listof Integer)`, from 400 to 599, the statuses that are retried | `(429 503)` |
| `methods` | `(Listof Symbol)`, the methods for which a status or a sent request is retried | `(get head put delete)` |

Raises `&http-request-error` for `unknown-key`, `repeated-key` and
`missing-value`, then for `not-an-attempt-count`, `not-a-backoff`,
`not-a-boolean`, `not-a-status-list` and `not-a-method-list`. See
[Redirects and retries](redirects-and-retries.md).

### `http-retry?`

```text
http-retry? : Any -> Boolean
```

Returns whether the value is a retry policy. Raises nothing. See
[Redirects and retries](redirects-and-retries.md).

## `(http-client)`: groups

### `call-with-request-group`

```text
call-with-request-group : Session Any ... (Go -> Any) -> Any
go : Symbol String Any ... -> Pending
```

`(call-with-request-group SESSION KEY VALUE ... PROC)` calls `PROC` with
`go`. `go` starts a call, with the arguments that `http-request` accepts,
and returns the pending of the call immediately. Every call runs on this one
thread. `call-with-request-group` returns after every call that it started
has ended. Its only key:

| Key | Type | Default |
|:--|:--|:--|
| `limit` | `(U Positive-Integer #f)`, the maximum number of calls in flight | `#f` |

Raises an assertion violation inside a critical section, before anything
else, and for an argument that is not a session or a last argument that is
not a procedure. Raises `&http-request-error` for `unknown-key`,
`repeated-key`, `missing-value` and `not-a-limit`. `go` raises what the
checks of `http-request` raise, and `stream-in-group` for a producer. `go`
raises `&http-group-error` with reason `wrong-thread` from another thread,
and with reason `closed` after `PROC` has returned. After `PROC` returns,
`call-with-request-group` raises the first failure that no `http-await`
raised. See
[Groups](groups.md).

### `http-pending?`, `http-await`

```text
http-pending? : Any -> Boolean
http-await : Pending -> Response
```

`http-await` waits for the call, drives the complete group during the wait,
and returns the response of the call. It can be called any number of times.
Raises an assertion violation for any value that is not a pending, or
inside a critical section. Raises `&http-group-error` with reason
`wrong-thread` from another thread. Raises the failure of the call, as
`http-request` raises it. Raises `&http-group-error` with reason `cancelled`
for a cancelled call. `http-pending?` raises nothing. See
[Groups](groups.md).

### `http-pending-done?`

```text
http-pending-done? : Pending -> Boolean
```

Advances the group one step, without waiting, and then returns whether the
call has ended. Raises an assertion violation for any value that is not a
pending, or inside a critical section; and `&http-group-error` with reason
`wrong-thread` from another thread. See [Groups](groups.md).

### `http-pending-cancel`

```text
http-pending-cancel : Pending -> Void
```

Ends the call as cancelled, without waiting. A call that has ended keeps
its outcome. Raises an assertion violation for any value that is not a
pending, and `&http-group-error` with reason `wrong-thread` from another
thread. See [Groups](groups.md).

### `http-parallel`

```text
http-parallel : Session (Listof (Pairof Symbol (Pairof String (Listof Any)))) Any ... -> (Listof Response)
```

`(http-parallel SESSION SPECS KEY VALUE ...)` runs each spec,
`(METHOD URL KEY VALUE ...)`, in one group, and returns the responses in
the order of the specs. Every spec is checked before any spec is sent. Its
only key:

| Key | Type | Default |
|:--|:--|:--|
| `limit` | as for `call-with-request-group` | `#f` |

Raises an assertion violation inside a critical section, before anything
else; for an argument that is not a session; and for specs that are not a
list of lists, each of a method, a URL, and then keys. Raises
`&http-request-error` for `unknown-key`, `repeated-key`, `missing-value` and
`not-a-limit`. Raises the refusal of each spec, as `http-request` and
`curl-request-check` make it, and `stream-in-group` for a producer. Raises
the failure of the first call that fails, after the other calls have ended.
See [Groups](groups.md).

## `(http-client)`: conditions

Each condition type below, except `&http-exchange`, is an `&http-error`,
under `&curl-error`. The accessors of a type raise an assertion violation
for a value of another kind. The violation reports the value by its kind,
never the value itself.

### `&http-error`, `http-error?`

```text
http-error? : Any -> Boolean
```

`&http-error` is the base of the condition types that the high level
defines, except `&http-exchange`. Raises nothing. See [Errors](errors.md).

### `&http-request-error`, `http-request-error?`, `http-request-error-field`, `http-request-error-value`, `http-request-error-reason`, `http-request-error-reasons`

```text
http-request-error? : Any -> Boolean
http-request-error-field : &http-request-error -> Symbol
http-request-error-value : &http-request-error -> Any
http-request-error-reason : &http-request-error -> Symbol
http-request-error-reasons : (Listof Symbol)
```

A key or a value that the high level checks was refused. The accessors
return the key, its value, and the reason. The reasons are `unknown-key`,
`repeated-key`, `missing-value`,
`body-and-form`, `multipart-beside-body`, `body-not-allowed`, `not-a-body`,
`not-name-value-pairs`, `not-a-redirect-count`, `not-a-boolean`,
`not-a-retry-policy`, `not-an-attempt-count`, `not-a-backoff`,
`not-a-status-list`, `not-a-method-list`, `not-a-limit`, `stream-in-group`
and `body-length-mismatch`. Raises an assertion violation, from an accessor,
for a value of another kind. See [Errors](errors.md).

### `&http-redirect-error`, `http-redirect-error?`, `http-redirect-error-reason`, `http-redirect-error-response`, `http-redirect-error-location`, `http-redirect-error-reasons`

```text
http-redirect-error? : Any -> Boolean
http-redirect-error-reason : &http-redirect-error -> Symbol
http-redirect-error-response : &http-redirect-error -> Response
http-redirect-error-location : &http-redirect-error -> (U String #f)
http-redirect-error-reasons : (Listof Symbol)
```

`&http-redirect-error` is for a redirect that the rules do not follow. The
accessors return the reason, the response that asked for the redirect, and
the `Location` of that response. The reasons are `too-many-redirects`,
`bad-location`, `insecure-redirect` and `body-not-replayable`. Raises an
assertion violation, from an accessor, for a value of another kind. See
[Redirects and retries](redirects-and-retries.md) and
[Errors](errors.md).

### `&http-timeout`, `http-timeout?`, `http-timeout-timeout-ms`

```text
http-timeout? : Any -> Boolean
http-timeout-timeout-ms : &http-timeout -> Positive-Integer
```

The `timeout-ms` of a call passed. `http-timeout-timeout-ms` returns that
bound. Raises an assertion violation, from an accessor, for a value of
another kind. See [Errors](errors.md).

### `&http-group-error`, `http-group-error?`, `http-group-error-reason`, `http-group-error-reasons`

```text
http-group-error? : Any -> Boolean
http-group-error-reason : &http-group-error -> Symbol
http-group-error-reasons : (Listof Symbol)
```

`&http-group-error` is for a refusal of a request group, or for the await of
a cancelled call. The reasons are `wrong-thread`, `closed`
and `cancelled`. Raises an assertion violation, from an accessor, for a
value of another kind. See [Groups](groups.md) and [Errors](errors.md).

### `&http-exchange`, `http-exchange?`, `http-exchange-method`, `http-exchange-url`, `http-exchange-history`, `http-exchange-transfers`

```text
http-exchange? : Any -> Boolean
http-exchange-method : &http-exchange -> Any
http-exchange-url : &http-exchange -> Any
http-exchange-history : &http-exchange -> (Listof Response)
http-exchange-transfers : &http-exchange -> Natural
```

`&http-exchange` is the context that every condition raised by a call
carries, under `&condition`. The accessors return the method and the URL as
the caller passed them, the responses that redirected, oldest first, and the
number of transfers that the engine accepted for the call. Raises an assertion
violation, from an accessor, for a value of another kind. See
[Errors](errors.md).
