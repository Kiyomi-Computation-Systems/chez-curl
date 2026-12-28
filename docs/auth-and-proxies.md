# Auth and proxies

This page describes how to send credentials to a server, and how to use a
proxy. Both levels accept the same keys: on a request at the low level, and
on a session or a call at the high level.

## Credentials

`credentials` sets one scheme, and what the scheme sends:

```scheme fragment
(make-curl-request "https://example.com/" 'credentials '(basic "user" "pass"))
(make-curl-request "https://example.com/" 'credentials '(digest "user" "pass"))
(make-curl-request "https://example.com/" 'credentials '(bearer "token"))
(http-get session "https://example.com/" 'credentials '(basic "user" "pass"))
```

- **Basic and Bearer** are sent on the first request.
- **Digest** sends a request without credentials first. After the server
  responds with a challenge, Digest sends the credentials in a second
  request inside the same transfer. A request with a body, a `post` or a
  `put`, to a server that never challenges is therefore sent twice, the
  first time with no body. Which Digest algorithms work
  [varies by libcurl](libcurl-versions.md#auth).
- **Each string is sent as UTF-8.** libcurl 8.23.0 percent-encodes the
  non-ASCII bytes of a Digest user name, but still hashes the raw bytes. A
  server therefore refuses a non-ASCII Digest user name from 8.23.0.
- **A wrong password is not a failure:** the call returns the 401 of the
  server.
- **No length is checked.** libcurl sends what fits. A 1 MiB Basic password
  or Bearer token fails before anything is sent, with a libcurl code that
  [varies by libcurl](libcurl-versions.md#auth).

**Refused when you make the request,** with `&curl-request-error`:

| Reason | What |
|---|---|
| `credentials-bytes` | a control character, U+0000 to U+001F or U+007F, in any string: libcurl would write the character into the header unchanged; or a `:` in a Basic user name, where Basic ends the user name |
| `credentials-empty` | an empty token, or a user and a password that are both empty |
| `credentials-beside-authorization` | credentials together with your own `Authorization` header: libcurl would send one or both |
| `digest-with-stream` | Digest together with a streamed body or a streamed response: the second request of Digest would break the stream. Basic and Bearer work with streams |

**Refused when you submit:** credentials together with a URL that contains a
user or a password, with reason `credentials-beside-userinfo`. Pass the
credentials in one way only. Whether an empty `@` counts
[varies by libcurl](libcurl-versions.md#auth).

A refusal never contains your secret, only its scheme and part, such as
`(basic password)`.

**At the high level,** `credentials` on a session and on a call are the same
key. The value on a call replaces the value on its session, and so does
`#f`. A redirect keeps the credentials within one origin, and drops them for
another origin, as it drops `Authorization`. A redirect within the origin to
a URL that contains a user or a password fails the call with reason
`credentials-beside-userinfo`.

**A transfer makes at most 30 requests inside itself.** These include the
requests of an auth round, of a stale Digest challenge, and of a resend
after a 417. A server that responds with 417, or with a stale challenge,
without end therefore ends the transfer with code 47. The transfer ends
sooner, with reason `header-limit`, when the heads of those responses
together pass the cap on response headers ([Errors](errors.md)). When
libcurl resends a request that a dead connection lost, the resend does not
count.

## Proxies

`proxy` sets how a request reaches the server:

- **`environment`, the default,** uses the proxy that an environment
  variable specifies (below), or a direct connection when no variable
  specifies a proxy.
- **`#f`** uses a direct connection, whatever the variables contain.
- **A URL,** `http://` or `https://`, sends every transfer through that
  proxy. `no_proxy`, `NO_PROXY` and the proxy variables send nothing around
  that proxy.

```scheme fragment
(make-curl-request "https://example.com/" 'proxy "http://proxy.example:3128")
(make-curl-request "https://example.com/"
                   'proxy "https://user:pass@proxy.example"
                   'proxy-ca-file "/etc/ssl/proxy-ca.pem")
```

- **The credentials of a proxy URL are its user and password,**
  percent-decoded, sent by Basic on the first request.
- **An `http://` request is sent complete to the proxy.** An `https://`
  request goes through a `CONNECT` tunnel, and the proxy sees only the
  `CONNECT`.
- **A proxy URL with no port gets the default port of its scheme,** 80 or
  443, on every libcurl version.
- **The TLS of an `https://` proxy has separate keys.** `proxy-ca-file` is
  the only CA file for the proxy; without it, the store of libcurl is used.
  `proxy-verify`, `#t` by default, checks the certificate and the name of
  the proxy. The `ca-file` and `verify` of a request never apply to the
  proxy, and `proxy-ca-file` and `proxy-verify` never apply to the server. A
  `proxy-ca-file` is refused because of the environment in the same cases as
  a `ca-file` ([TLS and the environment](tls-and-environment.md)).

**Refused when you submit.** The refusal reports the field, and never the
URL, which can contain a password:

| Reason | What |
|---|---|
| `proxy-url` | a URL that does not parse, or whose user or password contains a `%` that is not followed by two hex digits |
| `proxy-scheme` | a scheme other than `http` or `https`, for example `socks5://` |
| `proxy-url-parts` | a path, a query or a fragment |
| `credentials-bytes` | a user or password that decodes to a control byte, or to bytes that are not UTF-8, or a user that decodes to a `:` |
| `credentials-empty` | a user and a password that are both empty |
| `proxy-tls-without-https-proxy` | a `proxy-ca-file`, or `proxy-verify #f`, together with any proxy that is not an `https://` URL |
| `prior-knowledge-through-proxy` | `http/2-prior-knowledge`, which libcurl ignores through a proxy |
| `https-proxy-unsupported` | an `https://` proxy on a libcurl built without HTTPS-proxy support; that libcurl would write the complete URL into its error buffer |
| `proxy-tls-in-tls` | an `https://` URL through an `https://` proxy, where TLS inside TLS stalls until the timeout: always on the Ubuntu libcurl 8.5.0 with GnuTLS, and on 7.85.0 unless the request asks for `http/1.1` |

**Refused when you make the request:** a `Proxy-Authorization` header, in
any letter case, with reason `proxy-authorization-header`. Inside a
tunnel, libcurl would send the header to the server. Put the credentials of
a proxy in the proxy URL.

**A refused `CONNECT`** fails the transfer with a libcurl code that
[varies by libcurl](libcurl-versions.md#proxies).
`curl-transfer-error-connect-code` returns the status from the proxy, such
as 403, 407 or 502, on every version. A retry policy treats the failure as a
response with that status, so the default policy never retries a 403 or a
407.

**Tunnels before libcurl 8.19.0** are never shared. Each `https://` request
through a proxy URL opens a separate connection. With credentials, the
request closes the connection when the request ends. No later request
therefore uses a tunnel that the credentials of another request opened. On
those versions, credentials in a proxy URL also stop HTTP/2 multiplexing on
that engine, permanently, from the first such request: no two requests share
a connection at the same time. A request that starts after another request
ended can still reuse the connection of the ended request.

**At the high level,** sessions and calls accept `proxy`, `proxy-ca-file`
and `proxy-verify`. A value on a call replaces the value on its session. A
call that sets `proxy` drops the `proxy-ca-file` and `proxy-verify` of the
session. Every request that a redirect makes goes through the same proxy,
with the credentials of the proxy, even to another server.

## The environment's proxy

With `proxy environment`, libcurl reads the variables for each transfer.
`http_proxy`, `https_proxy`, `HTTPS_PROXY`, `all_proxy` and `ALL_PROXY`
specify the proxy. `no_proxy` and `NO_PROXY` list the hosts that are reached
directly. `HTTP_PROXY`, in upper case, is ignored.

- **libcurl reads the user and password of a proxy from the environment,**
  and chez-curl checks no part of them. A user or password that decodes to a
  control byte, `%00` to `%1F`, makes some libcurl versions skip the proxy
  and connect directly ([What varies](libcurl-versions.md#proxies)). Put the
  credentials of a proxy in the proxy URL of a request, which is checked.
- **An `https://` proxy from the environment is checked against the store of
  libcurl.** On Guix, that store is the store that `SSL_CERT_FILE` selects.
  `proxy-ca-file` and `proxy-verify` apply only to a proxy URL.
- **Through a proxy that does not tunnel,** which is the case for an
  `http://` request, libcurl ignores prior knowledge and sends HTTP/1.1 to
  the proxy. With a proxy URL, prior knowledge is refused when you submit.
  With a proxy from the environment, nothing knows that a proxy is in use.
- **No submit knows the proxy from the environment.** A proxy from a
  variable that stalls on TLS inside TLS is therefore not refused.

## The hatch

`(curl unsupported)` refuses every libcurl option that the keys on this page
set, and the twins of those options. [The hatch](hatch.md) lists those
options, and the few related options that it still accepts.
