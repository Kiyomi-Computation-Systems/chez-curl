# The hatch: `(curl unsupported)`

`(curl unsupported)` attaches a libcurl option to a request by the name of
the option. Use it for anything that the keys of the request do not cover:

```scheme fragment
(import (rnrs) (curl) (curl unsupported))

(curl-request-with-options
 (make-curl-request "https://example.com/")
 '(("LOW_SPEED_LIMIT" . 1000) ("LOW_SPEED_TIME" . 30)))
```

`curl-request-with-options` returns a new request. The new options follow
any options that the request already carried. `curl-request-with` keeps the
options. The high level accepts no hatch options.

## What it is

- **The hatch is unsupported.** There is no promise that the hatch stays the
  same. A hatch option is set last, after every option that chez-curl sets.
  A hatch option can therefore change behaviour that chez-curl tested
  without it, and chez-curl does not test the result.
- **A name is the libcurl name of the option,** without `CURLOPT_`, in any
  letter case.
- **A value is plain data,** of the type of the option: an exact integer for
  a long option, an enumerated option or an `off_t` option; a string; a list
  of strings; or a bytevector for a blob option, which libcurl copies. A
  value of the wrong shape or range raises an assertion violation.
- **An option is checked when you attach it.** The request keeps a private
  copy, so a later change to your string changes nothing. libcurl still
  checks the value when the transfer is set up. A value that libcurl refuses
  fails the transfer with reason `setopt-failed`, and the failure reports
  the option.
- **`VERBOSE` and `NOPROGRESS` write to the stderr of your program.**
  `VERBOSE` writes every header that it sends, including a header that
  contains a password.
- **A path is opened exactly as you wrote it,** with no check: `/dev/stdin`
  is the stdin of your program.

## What it refuses

A refusal raises `&curl-request-error` with field `options`, and reports the
option:

| Reason | What |
|---|---|
| `unknown-option` | a name that the loaded libcurl does not know |
| `unsupported-type` | an option whose value is a pointer, an object or a callback |
| `embedded-nul`, `line-break` | a string, or a string in a list, that contains NUL, or CR or LF |
| `repeated-option` | an option that the request already carries, under any of its names |
| `owned-option` | an option that chez-curl owns; options are compared by id, so an alias is refused too |

chez-curl owns:

- **every option that chez-curl sets,** for every transfer or for a key of a
  request: the URL, the method, the body, the headers, the timeouts, the TLS
  checks, the proxy, the credentials, the cookie jar, the HTTP version, the
  callbacks, and `MAXREDIRS`, pinned at 30;
- **the twin of each such option,** an option that does the same job in
  another way: `TIMEOUT`, `MAXFILESIZE`, `POSTFIELDS`, `PORT`, `USERPWD`,
  `NETRC`, `HSTS`, `PRE_PROXY`, `PROXYHEADER`, every `PROXY_` TLS option,
  and others;
- **two options that would undo the work of chez-curl:** `MIME_OPTIONS`,
  which changes how the name and filename of a multipart part are escaped,
  and `SUPPRESS_CONNECT_HEADERS`, which hides the `CONNECT` response of a
  proxy from the cap on response headers;
- **a few options that reach past your request:** `COOKIEFILE`, `COOKIEJAR`
  and `RESUME_FROM`, which can read stdin or write stdout; `COOKIELIST`,
  which reaches a jar that other requests share; `RESOLVE`, which steers
  later requests; `DOH_URL`, which skips the `proxy` key;
  `SSLENGINE_DEFAULT`, which sets the OpenSSL default for the complete
  process; and `CONNECT_ONLY`, which sends no request.

By topic, the hatch also refuses:

- **credentials:** `HTTPAUTH`, `USERNAME`, `PASSWORD`, `XOAUTH2_BEARER`,
  `AWS_SIGV4`, `USERPWD` and `NETRC`;
- **proxies:** `PROXY`, `NOPROXY`, `PROXYAUTH`, `PROXYUSERPWD`,
  `PROXYUSERNAME`, `PROXYPASSWORD`, `HTTPPROXYTUNNEL`, `HAPROXYPROTOCOL`,
  `HAPROXY_CLIENT_IP`, `FORBID_REUSE`, `PRE_PROXY`, `PROXYPORT`, `PROXYTYPE`,
  `PROXYHEADER`, `HEADEROPT`, `SUPPRESS_CONNECT_HEADERS` and every `PROXY_`
  TLS option;
- **cookies:** `SHARE`, `COOKIE`, `COOKIEFILE`, `COOKIEJAR`, `COOKIELIST` and
  `COOKIESESSION`. `COOKIELIST` would clear or fill the jar of every
  transfer that uses that jar;
- **the HTTP version:** `HTTP_VERSION`, `SSL_ENABLE_ALPN`, `ALTSVC` and
  `ALTSVC_CTRL`, which can change the version or the server that a request
  reaches;
- **the response:** `HEADERFUNCTION`, `HEADERDATA`, `WRITEFUNCTION`,
  `HEADER` and the other callbacks.

libcurl 7.85.0 does not know `HAPROXY_CLIENT_IP` or `QUICK_EXIT`. On 7.85.0,
those two options are refused with reason `unknown-option`.

## What the hatch still accepts

These options were measured, and you can still attach them:

- `FAILONERROR`, which makes the 401 for a wrong password a failure with
  code 22; `AUTOREFERER`, `KEEP_SENDING_ON_ERROR`, `UNRESTRICTED_AUTH`,
  `DISALLOW_USERNAME_IN_URL`, `LOGIN_OPTIONS`, `SASL_AUTHZID`, `SASL_IR`,
  `SERVICE_NAME` and `NETRC_FILE`. None of these options changes what the
  `credentials` key sends;
- `PIPEWAIT`, `HTTP09_ALLOWED` and `HTTP200ALIASES`. The cap on response
  headers counts the alias status line of `HTTP200ALIASES` as a header line;
- `HTTP_TRANSFER_DECODING`: at 0, the trailers of a chunked body stay in the
  body, where `body-limit` bounds them, and no trailer is kept as a header;
- `CONNECT_TO`, which changes the host and port that a request reaches,
  including the host and port that a `CONNECT`
  request asks a proxy for. The cookies of a jar still
  follow the host of the URL;
- `HSTS_CTRL`, `PROXY_SERVICE_NAME`, `SOCKS5_AUTH` and `EXPECT_100_TIMEOUT_MS`.

What libcurl returns for a blob option can
[vary by TLS library](libcurl-versions.md#the-hatch).
