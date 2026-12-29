# What varies by libcurl

chez-curl passes most of a transfer to libcurl. Some behaviour therefore
depends on which libcurl is loaded. This page lists each such behaviour, by
topic. Everything on this page was measured on these libcurl versions, the
versions that the suites run on:

| Column | The libcurl |
|---|---|
| 7.85.0 | curl 7.85.0 built from source with OpenSSL |
| 8.5.0 | Ubuntu 24.04's 8.5.0, with OpenSSL and with GnuTLS, alike unless a cell says |
| 8.7.1 | Apple's 8.7.1, on macOS, with `CURL_SSL_BACKEND=secure-transport`, which `make test` sets there |
| 8.20.0 | Guix's 8.20.0, with GnuTLS |
| 8.23.0 | curl 8.23.0 built from source with OpenSSL |

A number in a cell is the libcurl code. The transfer fails with
`&curl-transfer-error`, with reason `perform-failed`, in the class that
[Errors](errors.md) lists for that code. "Alike" means that every libcurl
version behaved the same. A cell with two results is a race: either result
can occur.

The suites check the tables, by version. A section can then have one or
two lists. A list marked "Observed" is what was observed, and that no test
checks by version. A list marked "Where libcurl versions differ" is where
libcurl versions differ but chez-curl behaves the same on every version. No
test checks those differences by version either: the tests check the
behaviour of chez-curl.

## Multipart

A file part is read while the body is sent, after the last check of the
engine. For a file that changed after that check:

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| grown, HTTP/1.1 | the extra bytes sent past `Content-Length`: the server's answer | as 7.85.0 | 200, the body never closed | as 8.7.1 | as 8.7.1 |
| grown, HTTP/2 | 92 | the server's answer: 92 or 56 | 200, never closed | as 8.7.1 | as 8.7.1 |
| shrunk, HTTP/1.1 | waits until `timeout-ms`, 28, or for ever with none | as 7.85.0 | 26, at once | as 8.7.1 | as 8.7.1 |
| shrunk, HTTP/2 | 92, at once | as 7.85.0 | 26 | 26 | 26 |
| removed | 26, alike | | | | |
| swapped for a FIFO | held until a writer comes, then 200: alike | | | | |

- **A resend,** on a kept connection that died or on an HTTP/2 stream that
  was refused at its head, sends the complete body again, alike.
- **When a connection is reset** as the request of a 4 MiB file part
  arrives, the request is resent, or fails with code 55, by a race, alike.
- **The request size** of a failed multipart transfer counts only the head
  on 7.85.0 and 8.5.0, counts the head and the sent body on 8.20.0 and
  8.23.0, and is `#f` on 8.7.1.
- **The default part types** are the same on every libcurl version: see
  [The high level](high-level.md#multipart).

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- libcurl refuses the path of a file part with code 26, and still sends the
  part, as an empty field on 8.20.0 and 8.23.0. chez-curl fails the transfer
  with reason `part-file` on any result except 0.
- The escaping option of libcurl sends CR and LF raw in the name of a part
  on 7.85.0, 8.5.0, 8.7.1 and 8.20.0. chez-curl owns the option, never sets
  it, and refuses those bytes.

## Redirects and retries

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| a 302 to `javascript:alert(1)` | followed, as a relative path | `bad-location`, URL error 5 | as 8.5.0 | as 8.5.0 | as 8.5.0 |
| a 302 to `http://[::1/x` | `bad-location`, URL error 4 | `bad-location`, URL error 22 | as 8.5.0 | as 8.5.0 | as 8.5.0 |
| two `Location` headers | the first followed | as 7.85.0 | as 7.85.0 | 8 | 8 |
| a `post` to a refused port, retried | 3 transfers | 3 | 1: its size is unknown, so counted as sent | 3 | 3 |
| a retry that runs out of time having sent nothing | the last failure, 28, no `&http-timeout` | as 7.85.0 | `&http-timeout` | as 7.85.0 | as 7.85.0 |
| a proxy that closes a `CONNECT`, a `post` outside the policy's methods | tried once: the size counts the `CONNECT` | 3 times | once | 3 | 3 |
| the same, a `get` in the methods | 3 times, alike | | | | |

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- A `Location` of `#` and a fragment drops the last segment and the query on
  7.85.0, 8.5.0 and 8.7.1. The high level sets the fragment itself.
- 7.85.0 follows inside one transfer without a bound: a 417 or a stale
  Digest challenge can repeat forever. chez-curl pins the bound at 30 on
  every libcurl version.

## Auth

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| Digest MD5, MD5-sess, SHA-256, SHA-256-sess | 200, alike | | | | |
| Digest SHA-512-256 | 401: it sends SHA-256's answer | 401 | 200 | 200 | 200 |
| a Digest user `üser` | 200, sent raw | 200 | 200 | 200 | 401: sent percent-encoded, the raw bytes hashed |
| a URL `http://@h/` or `http://:@h/` beside credentials | taken: your credentials sent | refused, `credentials-beside-userinfo` | as 8.5.0 | as 8.5.0 | as 8.5.0 |
| a URL `:p@`, `u@` or `u:@` beside credentials | refused, alike | | | | |
| a 1 MiB Basic password or Bearer token | 27, nothing sent | 27 | 100 | 100 | 100 |

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- Credentials that are both `""`: 8.23.0 sends no header. chez-curl refuses
  them with reason `credentials-empty`.

## Proxies

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| a proxy URL `http://@p` or `http://:@p` | taken: no `Proxy-Authorization` | refused, `credentials-empty` | as 8.5.0 | as 8.5.0 | as 8.5.0 |
| `https://` through an `https://` proxy URL | refused, `proxy-tls-in-tls`, unless `http/1.1` | OpenSSL: runs; GnuTLS: refused, always | runs | runs | runs |
| a `CONNECT` refused, 403, 407, 502 or 503 | 56, the size the `CONNECT`'s bytes | 56, size 0 | 56, size `#f` | 7, size 0 | 7, size 0 |
| a proxy that closes a `CONNECT` | 56, no status, alike | | | | |
| two `https://` requests in turn through one proxy URL | each its own `CONNECT`; with credentials the first closes as it ends | as 7.85.0 | as 7.85.0 | the second rides the first's tunnel | as 8.20.0 |
| credentials in a proxy URL, two HTTP/2 streams live | the engine stops multiplexing, for good | as 7.85.0 | never multiplexes | nothing changes | as 8.20.0 |
| `https_proxy` set, beside a live tunnel opened with credentials | its own `CONNECT`, refused 407: 56 | as 7.85.0 | 56 | its own `CONNECT`, refused 407: 7 | as 8.20.0 |

`curl-transfer-error-connect-code` returns the status from the proxy on
every libcurl version.

Observed, and no test checks it by version:

- A proxy variable whose user or password decodes to a control byte makes
  the transfer skip the proxy and connect directly, on 7.85.0 and 8.5.0.
  8.20.0 and 8.23.0 fail the transfer with code 3.

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- A proxy URL with no port: libcurl tries 1080, and 8.23.0 tries 80.
  chez-curl sets the default port of the scheme.
- `socks5://` parses only on 8.23.0. chez-curl refuses every scheme except
  `http` and `https`, with reason `proxy-scheme`.
- An empty `@` sent `:` on 8.5.0 and 8.20.0, and nothing on 8.23.0.
  chez-curl refuses it on every version except 7.85.0, when you submit, with
  reason `credentials-empty`. 7.85.0 reports no user for an empty `@`, so
  chez-curl accepts it on 7.85.0, as the table shows.
- A user that decodes to a control byte connected directly on 7.85.0 and
  8.5.0. chez-curl refuses such a user on every libcurl version when you
  submit, with reason `credentials-bytes`.
- 7.85.0 let a request use a tunnel that the credentials of another user
  opened (CVE-2026-3784). Before 8.19.0, chez-curl shares no tunnel.

## Cookies

A line of a read that is marked "refused by a load" is a line that
`curl-cookie-jar-load!` refuses with reason `cookie-line`.

| What a server sets | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| `Path=`, `Path=TRUE`, `Path=FALSE`, `Path=rel` | listed as given, refused by a load; sent | as 7.85.0 | as 7.85.0 | listed with `/`; sent | as 8.20.0 |
| a tab in a name or a value | listed as eight fields, refused by a load; sent | dropped | dropped | dropped | dropped |
| a tab in `Path` | eight fields, refused by a load; not sent | dropped | dropped | dropped | dropped |
| `__secure-a`, `__SECURE-b`, `__host-c` with a path, `__HOST-d` with a domain, none `Secure` | listed, refused by a load; sent | dropped | dropped | as 7.85.0 | as 7.85.0 |
| a loaded line already expired | listed until a cookie is added | as 7.85.0 | as 7.85.0 | dropped at once | as 8.20.0 |
| a 4,003-byte cookie, then a URL past 4,200 bytes or a 4,300-byte `User-Agent` | the head never ends: 28 at `timeout-ms` | 200 | 200 | 200 | 200 |
| `Domain=localhost` set at `a.localhost` | kept, not sent there | dropped | as 7.85.0 | dropped | as 7.85.0 |
| `Domain=localhost` set at `localhost` | `.localhost`; sent | host-only; sent | as 7.85.0 | as 7.85.0 | as 7.85.0 |
| `__Host-dom; Secure; Path=/; Domain=localhost` at `localhost` | dropped | kept, host-only; sent | dropped | dropped | dropped |
| the default path, set at `/cookies/a/b/page` | `/cookies/a/b/` | as 7.85.0 | as 7.85.0 | `/cookies/a/b` | as 8.20.0 |
| `Max-Age` of 1,000 days | kept past 400 days | as 7.85.0 | as 7.85.0 | capped at 400 days | as 8.20.0 |
| `Max-Age=-1` | kept, a session cookie, sent | listed with expiry 1, not sent | as 8.5.0 | dropped | dropped |
| deleted by `Max-Age=0` | listed, expiry 1, until the next request | as 7.85.0 | as 7.85.0 | gone at once | as 8.20.0 |

The effect of `Domain=localhost` depends on the public suffix list that a
libcurl is built with. 8.5.0 and 8.20.0 have a list, and the other versions
do not.

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- A loaded line with a control byte, empty fields, a relative path, or a
  prefix in another case is stored, merged, kept or dropped, depending on
  the version. The load refuses each such line.
- A loaded cookie longer than the 8,190 bytes of the `Cookie` line left the
  head open on every libcurl version. The load caps a name and value at
  4,096 bytes.
- A share that contained HSTS carried an entry to the next transfer on 8.5.0
  and later. A jar shares only cookies.

## The HTTP version

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| `http/2-prior-knowledge` to an HTTP/1.1 server | 52 | 56 | 16 or 56 | 16 | 16 |
| two prior-knowledge requests in one batch | one connection | two | two | two | two |
| a request started once a live one's head is in | reuses its connection | reuses | opens its own | reuses | reuses |
| two transfers at once to one HTTP/2 origin | share a connection | share | each its own | share | share |

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- Prior knowledge over `https://`: 8.20.0 and 8.23.0 offer only HTTP/2, and
  an HTTP/1.1 server fails the transfer with code 35. chez-curl refuses it
  on every version, with reason `prior-knowledge-over-https`.

## Streams

At the high level:

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| a final HTTP/2 303, unfollowed, once 64 KiB of a 4 MiB body went | the 303 and its body | as 7.85.0 | as 7.85.0 | never ends: the call's bound, 28, `&http-timeout` | as 8.20.0 |

At the low level, for a response that arrives while a streamed body is still
being put. "At once" ends the transfer when the response arrives. "At your
put" ends the transfer only at your next put or end:

| The answer | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| HTTP/1.1 413, closing | at your put, 413 | at once, 413 | at once, 413 | at once, 413 | at once, 413 |
| HTTP/1.1 413, kept alive | at your put, 413 | at your put, 413 | at your put, 413 | at once, 413 | at once, 413 |
| HTTP/1.1 200, closing | at your put, 200 | at once, 200, the body cut | at once, 200, cut | at once, 200, cut | at once, 200, cut |
| HTTP/1.1 200, kept alive | at your put, 200, alike | | | | |
| HTTP/2 413 | at your put, 413 | at your put, 413 | at your put, 413 | at once, 413 | at once, 413 |
| HTTP/2 200 | at your put, then the timeout, 28 | at once, 200, cut | at your put, 200, or 55 | at your put, 200, or 55 | at your put, 200 |

Where the transfer ends at your put, libcurl still asks for the remaining
body, and a producer is still called for it.

Observed, and no test checks it by version:

- 8.5.0 over HTTP/2 can, rarely, read nothing from a transfer that is paused
  for sending, until the body resumes. A head wait then returns `#f` at its
  bound. Put or end the body first, or bound the wait and then put.
- On 7.85.0, an early HTTP/2 200 never ends the transfer while a body that
  was passed complete, as one bytevector, is still being sent.
- At the low level, an HTTP/2 3xx that arrives before a body is completely
  sent never ends on 8.20.0 and 8.23.0, as in the row for the high level
  above.

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- 7.85.0 and 8.5.0 lose the refusal of a piece that is made while a paused
  transfer resumes, and 8.7.1 passes a refused piece again. The reason that
  chez-curl recorded is the result on every libcurl version.
- The Ubuntu 8.5.0 spins the CPU while a transfer is paused, and 7.85.0
  spins during a paused HTTP/2 upload. The engine paces its poll.
- On 8.7.1, the failure of one HTTP/2 stream fails the other streams on its
  connection, and a paused stream fills the 64 MiB cap of libcurl. On 8.7.0
  and 8.7.1 the engine does not multiplex.
- An `Expect: 100-continue` anywhere in the value counts on 7.85.0 and
  8.5.0, and only as a list element on 8.20.0 and 8.23.0. A stream refuses
  both forms.

## Engines and groups

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| a request right after 8 pooled connections the server closed unannounced | 200 | 200 | 200 | 200 | 55: "Connection died, tried 5 times before giving up" |
| a name lookup that stalls: a cancel, a transfer beside it, a 500 ms timeout | each waits for the lookup | prompt | not measured | prompt | prompt |

libcurl before 7.87.0 cannot abandon the thread of a stalled lookup. On
those versions, a cancel, a timeout or a stop during a stalled lookup waits
for the lookup, up to the timeout of the resolver.

Observed, and no test checks it by version:

- On 7.85.0 a stalled lookup delays the wait of a group for its calls, as it
  delays the cancel of the engine, up to the resolver timeout of glibc.
- On 8.20.0 each stopped engine leaves two resolver threads running for about
  2 s.

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- The Guix 8.20.0 reads back a wake-up that was made before its perform, and
  then waits up to 1 s. The engine checks its queue first.

## Errors

The cap on response headers, and the limits of libcurl itself that can be
reached first. "hl" is reason `header-limit`, class `&curl-too-large`,
together with the code shown next to it:

| The response | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| 1,001 header lines, HTTP/1.1 | hl 23 | hl 23 | hl 23 | hl 23 | hl 23 |
| the cap passed in an HTTP/2 head | hl 23 | hl 23 | hl 56 | hl 23 | hl 23 |
| the cap passed in HTTP/2 trailers | hl 23 | hl 0 | hl 23 | hl 23 | hl 23 |
| one header line of 102,400 bytes, HTTP/1.1, or of 1 MiB | 27 | 27 | 100 | 100 | 100 |
| that line over HTTP/2 | 27 | 27 | 56 | 16 | 56 |
| that line over HTTP/2, not Huffman-codable | 52 | 56 | 16 | 16 | 16 |
| an HTTP/2 head of 131,072 bytes | 56 | hl 23 | hl 56 | hl 23 | hl 23 |
| an HTTP/2 head of 307,199 bytes | 56 | 56 | hl 56 | hl 23 | hl 23 |
| HTTP/2 trailers past nghttp2's limit | 56 | 56 | 56 | 16 | 56 |
| a trailer line of 5,000 bytes, HTTP/1.1 | 56 | 56 | 100 | 100 | 100 |
| a trailer line of 5,000 bytes, HTTP/2 | 200, the trailers among the headers | 200 | 200 | 200 | 200 |
| 6,000 HTTP/2 trailers | hl 23 | hl 0 | hl 23 | hl 23 | 56 |

Other results:

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| a status line `HTTP/1.1 2000 OK` | 1 | 1 | 1 | 200, the body kept | 200 |
| two different `Content-Length`s | 200, both headers kept | 200 | 200 | 8 | 8 |
| a NUL in a header: the error buffer | `Nul byte in header` | as 7.85.0 | as 7.85.0 | as 7.85.0 | `NUL byte in header` |
| the request size of a transfer that ran | its bytes, 0 if none | as 7.85.0 | `#f`, unknown, 8.7.0 too | as 7.85.0 | as 7.85.0 |

## Responses and requests

Observed, and no test checks it by version:

- On a reused connection, 8.20.0 reported the name-lookup, connect and
  TLS-handshake timings as 0, and 7.85.0 reported a small connect time.
- 8.5.0 returns the empty value of a response header as a single CR, also in
  `curl-response-headers`.
- Reading many headers costs about n² before 8.23.0. The cap of 1,000 lines
  bounds this cost.
- A request URL longer than about 131,000 characters waited until its
  timeout on 8.5.0. 7.85.0, 8.20.0 and 8.23.0 sent URLs of about a million
  characters.
- `curl-response-effective-url` is the effective URL that libcurl reports.
  For a request URL that contains a user and a password, such as
  `http://alice:secret@host/`, 8.20.0 returned the URL with the user and the
  password. The curl tool of each upstream release showed where this
  changes: 7.85.0, 8.5.0, 8.20.0 and 8.22.0 printed the user and the
  password, and 8.23.0 and 8.24.0 printed the URL without them. Apple's
  8.7.1 was not measured. A libcurl that a distribution has patched can
  differ from the upstream release with the same version. `http-response-url`
  does not depend on the libcurl version: chez-curl builds that URL, and it
  keeps the user and the password of the request URL.

## URLs

A refusal raises `&curl-url-error`. Its code and reason are those of the URL
API: 3 `malformed-input`, 4 `bad-port-number`, 5 `unsupported-scheme`, 20
`bad-fragment`, 21 `bad-hostname`, 22 `bad-ipv6`, 25 `bad-path`, 26
`bad-query`, 28 `bad-slashes`. These are the results of a direct call. The
redirects of the high level behave the same on every version.

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| resolve `#frag` against `http://example.com/a/b/c?q=1`, and any `#` reference so | `http://example.com/a/b/#frag` | as 7.85.0 | as 7.85.0 | `http://example.com/a/b/c?q=1#frag` | as 8.20.0 |
| resolve `""` against `http://a/b/c/d;p?q` | `http://a/b/c/` | refused, 3 | refused, 3 | the base | as 8.20.0 |
| resolve `g:h` | `http://a/b/c/g:h` | refused, 5 | refused, 5 | refused, 5 | refused, 5 |
| resolve `http:g` | `http://a/b/c/http:g` | refused, 28 | refused, 28 | refused, 28 | refused, 28 |
| resolve the bytes `javascript:alert(1)` | `.../a/b/c/javascript:alert(1)` | refused, 5 | refused, 5 | refused, 5 | refused, 5 |
| resolve the bytes `http://[::1/x` | refused, 4 | refused, 22 | refused, 22 | refused, 22 | refused, 22 |
| resolve `é`, `?q=λ` or `?q=😀` | lower-case hex, `%c3%a9` | lower | lower | upper, `%C3%A9` | upper |
| parse `http://example.com/a b` | refused, 25 | refused, 3 | refused, 3 | refused, 3 | refused, 25 |
| parse `http://exa mple.com/` | refused, 21 | refused, 3 | refused, 3 | refused, 3 | refused, 21 |
| `curl-url-with-fragment` of a string holding a space, a tab, CR, 0x01 or 0x7F | refused, 20 | refused, 3 | refused, 3 | refused, 3 | refused, 20 |
| `curl-url-append-query` of `s=a b` | refused, 26 | refused, 3 | refused, 3 | refused, 3 | refused, 26 |
| `curl-url-part` `user` of `http://:pw@h.example/` | `#f` | `""` | `""` | `""` | `""` |
| `curl-url-part` of `http://u:@h.example/`: `url`, `password` | `http://u@h.example/`, `#f` | `http://u:@h.example/`, `""` | as 8.5.0 | as 8.5.0 | as 8.5.0 |
| `curl-url-part` `query` of `http://h.example/p?` | `""` | `""` | `""` | `#f` | `#f` |

Observed, and no test checks it by version:

- `curl-url-part` `host` of `[FE80::1%25ETH0]` keeps its case only on 7.85.0
  and 8.5.0. An empty zone, or `%25` or `%30` inside a zone, varies on
  8.23.0.
- `curl-url-resolve` of a string that contains 0x01 or 0x7F is refused on
  7.85.0 and 8.5.0. Bytes are encoded first, alike.
- `curl-url-resolve` of `#` and a fragment that contains `%XX`: 8.20.0 and
  8.23.0 return lower-case hex.

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- Setting one part changes the case of its `%XX`: to lower case on 7.85.0,
  8.5.0 and 8.20.0, and to upper case on 8.23.0. The part of
  `curl-url-append-query` is sent as written.

## TLS and finding libcurl

| What | Where |
|---|---|
| a `ca-file`, `verify` on, `SSL_CERT_FILE` or `SSL_CERT_DIR` set at the load | refused on any Guix libcurl, `environment-override`; ignored elsewhere |
| a `ca-file`, `verify` on, on macOS | refused while LibreSSL is in use, `keychain-fallback`; runs with `CURL_SSL_BACKEND=secure-transport` |
| a libcurl older than the floor; one without TLS | refused at the load, `below-floor`; `no-ssl` |
| a libcurl without multipart support | a multipart body refused at submit, `multipart-unsupported`; every other request runs |
| a libcurl without the header API | refused at the load, `missing-api` |

Observed, and no test checks it by version:

- On a libcurl built without HTTPS-proxy support, an `https://` proxy is
  refused with reason `https-proxy-unsupported`. Every measured libcurl has
  the support. The Apple 8.7.1 reports it only after its init, which is when
  chez-curl reads it.

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- The Ubuntu libcurl trusts its own CA directory together with a CA file.
  The transfer clears the directory, so a `ca-file` is the only anchor.
- GnuTLS reads a `pkcs11:` path as a token. Such a path is refused on every
  TLS library, with reason `pkcs11-url`.

## The hatch

| What | 7.85.0 | 8.5.0 | 8.7.1 | 8.20.0 | 8.23.0 |
|---|---|---|---|---|---|
| `ISSUERCERT_BLOB` at the right CA | 200 | 200 | 200 | `setopt-failed`, 4 | 200 |
| `ISSUERCERT_BLOB` at another CA | 83 | OpenSSL: 83; GnuTLS: 200, ignored | 200, ignored | `setopt-failed`, 4 | 83 |
| `SSLCERT_BLOB` at bytes that are no certificate | 58 | OpenSSL: 58; GnuTLS: 200, ignored | 58 | 200, ignored | 58 |
| an owned option this libcurl does not know, `QUICK_EXIT` or `HAPROXY_CLIENT_IP` | `unknown-option` | `owned-option` | `owned-option` | `owned-option` | `owned-option` |

Where libcurl versions differ, and chez-curl behaves the same on every
version. No test checks these differences by version:

- `RESUME_FROM` together with a body reads stdin on 7.85.0, and `UPLOAD` or
  `POST` after a multipart body reads stdin. chez-curl owns all three
  options.
