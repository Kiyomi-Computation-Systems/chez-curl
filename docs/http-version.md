# Choosing the HTTP version

The `http-version` key of a request asks for one HTTP version. Sessions and
calls accept `http-version` too. The value on a call replaces the value on
its session, and a redirect keeps the value.

```scheme fragment
(make-curl-request "https://example.com/" 'http-version 'http/2)
(http-get session "http://127.0.0.1:8080/" 'http-version 'http/2-prior-knowledge)
```

- **`#f`, the default,** lets libcurl choose: HTTP/2 over `https://` when the
  server offers HTTP/2, otherwise HTTP/1.1.
- **`http/1.1`** asks for HTTP/1.1 only. A server that speaks only HTTP/2
  refuses the request.
- **`http/2`** uses HTTP/2 over `https://` when the server offers HTTP/2,
  which is agreed in the TLS handshake, and otherwise HTTP/1.1. Over
  `http://`, `http/2` sends HTTP/1.1, with no `Upgrade`.
- **`http/2-prior-knowledge`** speaks HTTP/2 from the first byte, to an
  `http://` server that you know speaks HTTP/2.
  - With an `https://` URL, the request is refused when you submit it, with
    reason `prior-knowledge-over-https`. Use `http/2` there. A redirect to
    `https://` fails the call in the same way.
  - An HTTP/1.1 server fails the request, with a code that
    [varies by libcurl](libcurl-versions.md#the-http-version), and by timing.
  - Together with a proxy URL, the request is refused when you submit it,
    with reason `prior-knowledge-through-proxy`. Through a proxy from the
    environment, when the request does not tunnel, libcurl ignores
    `http/2-prior-knowledge` and sends HTTP/1.1 to the proxy
    ([Auth and proxies](auth-and-proxies.md)).

`curl-response-http-version` and `http-response-http-version` return the
HTTP version of the response: `http/1.0`, `http/1.1`, `http/2` or `http/3`.

## Connections

- **Requests started together each open a connection.** chez-curl never sets
  the libcurl option `PIPEWAIT`, so the requests do not wait to share one
  HTTP/2 connection. A request started later reuses an open connection.
- **Two prior-knowledge requests batched together** share one connection on
  libcurl 7.85.0, and open two connections from 8.5.0.
- **On libcurl 8.7.0 and 8.7.1, the Apple libcurl,** the engine turns
  multiplexing off. A request started while another request runs therefore
  opens a separate connection. On those versions, one failing or paused
  HTTP/2 stream would fail the other streams that share its connection.
- **A reused connection keeps its version.** The engine can already have an
  HTTP/2 connection to an `http://` server, made by prior knowledge. A
  request to that server with `#f` or `http/2` reuses that connection, and
  reads HTTP/2.

## The hatch

`(curl unsupported)` refuses the options that set or change the version.
[The hatch](hatch.md) lists those options, and the few related options that it still accepts.
