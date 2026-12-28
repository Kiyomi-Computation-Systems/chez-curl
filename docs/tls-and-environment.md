# TLS and the environment

This page describes what chez-curl and libcurl read from your process, which
libcurl is loaded, and how the certificate of a server is checked.

## Finding libcurl

chez-curl loads libcurl without help, one time per process, the first time
that your program reaches a name that needs libcurl. A program that imports
`(curl)` or `(http-client)` and uses a name from the library loads libcurl
before the first line of the program runs. A `guard` in the program
therefore cannot catch a refusal. The condition types, their predicates and
accessors, the reason lists and the accessors of `libcurl-info` load nothing.

chez-curl takes the first of these candidates that exists:

| Where | Candidates, in order |
|---|---|
| `CHEZ_CURL_LIBCURL` set | only that path, exactly as written; the path must be absolute |
| Linux, under Guix | `$GUIX_ENVIRONMENT/lib/libcurl.so.4`, `$GUIX_PROFILE/lib/libcurl.so.4`, `$HOME/.guix-home/profile/lib/libcurl.so.4`, `$HOME/.guix-profile/lib/libcurl.so.4`, `/run/current-system/profile/lib/libcurl.so.4` |
| Linux, elsewhere | `/usr/local/lib/libcurl.so.4`, `/usr/lib/TRIPLE/libcurl.so.4`, `/usr/lib64/libcurl.so.4`, `/usr/lib/libcurl.so.4`, `/usr/lib/TRIPLE/libcurl-gnutls.so.4` |
| macOS | `/usr/lib/libcurl.4.dylib`, the Apple libcurl |

TRIPLE is `x86_64-linux-gnu` on amd64 and `aarch64-linux-gnu` on arm64. A
process is under Guix when its C library comes from `/gnu/store/`. Under
Guix, no system directory is tried. Outside Guix, no Guix profile is tried.
The Homebrew libcurl and the MacPorts libcurl are reached only through
`CHEZ_CURL_LIBCURL`:

```sh
CHEZ_CURL_LIBCURL=/opt/homebrew/opt/curl/lib/libcurl.4.dylib scheme --libdirs src --program app.sps
```

The variable is read one time, at the load. A later change does nothing.

**A refusal** raises `&curl-library-unavailable`, at the load and again at
every later reference. The reason of the condition reports the cause:

| Reason | What happened | What to do |
|---|---|---|
| `invalid-override` | `CHEZ_CURL_LIBCURL` is set, but not to an absolute path; the empty string is such a value | set an absolute path, or unset the variable |
| `not-found` | no candidate exists; `curl-library-unavailable-candidates` lists every path that was tried | install libcurl, or set `CHEZ_CURL_LIBCURL` |
| `load-failed` | the loader refused the file; `-detail` contains the message of the loader | check the path and the architecture |
| `below-floor` | the libcurl is older than the version that [the Requirements section of README.org](../README.org) lists | point `CHEZ_CURL_LIBCURL` at a newer libcurl |
| `no-ssl` | the libcurl was built without TLS | use a libcurl built with TLS |
| `missing-api` | the libcurl was built without an API that chez-curl needs; `-detail` reports the API | use a more complete build |

Ubuntu 22.04, Debian 11 and RHEL 9 ship a libcurl older than the floor. On
those systems, build or install a newer libcurl, and set `CHEZ_CURL_LIBCURL`
to its path.

A libcurl built without multipart support still loads. A request with a
multipart body is then refused when you submit it, with reason
`multipart-unsupported`, and every other request works.

`(loaded-libcurl)` reports what was loaded: the path, the source of the
path, the version and the TLS library, as libcurl reports them before it
starts.

```scheme fragment
(libcurl-info-version (loaded-libcurl))      ; "8.20.0", say
(libcurl-info-source (loaded-libcurl))       ; override, guix-profile, system, ...
(libcurl-info-ssl-version (loaded-libcurl))  ; "GnuTLS/3.8.13", say
```

The Apple libcurl carries two TLS libraries. On the Apple libcurl,
`libcurl-info-ssl-version` reports the first TLS library, whichever library
is in use. LibreSSL is in use, unless `CURL_SSL_BACKEND` selects the other
library (below).

## Checking a server's certificate

A request checks the certificate and the name of the server by default.

- **`ca-file`** sets the only CA file to trust. When `ca-file` is `#f`, the
  default, the store of libcurl is used, as libcurl was built. No CA
  directory is read together with a CA file.
- **`verify #f`** turns the check off. Use it only to debug.
- **A `ca-file` that begins with `pkcs11:`**, in any letter case, is
  refused with reason `pkcs11-url`. GnuTLS reads such a path as a PKCS#11
  token, not as a file. Write the file as `./pkcs11:...`.
- **The TLS of an `https://` proxy has separate keys:** `proxy-ca-file` and
  `proxy-verify`. See [Auth and proxies](auth-and-proxies.md).

Two platforms can add another trust anchor to your CA file. On those
platforms, chez-curl refuses a request that has a `ca-file` and has `verify`
on, when you submit the request:

- **The Guix libcurl, `SSL_CERT_FILE` and `SSL_CERT_DIR`.** The Guix libcurl
  reads both variables when it loads. The Guix libcurl 8.20.0 uses
  `SSL_CERT_FILE` in place of your `ca-file`, and adds the certificates of
  `SSL_CERT_DIR`. Therefore, on any Guix libcurl, such a request is refused
  when either variable was set and not empty at the start of the program.
  The reason is `environment-override`, and the refusal reports each
  variable that was set. Unset both variables before you start the program,
  or omit `ca-file` to trust the store that the variables select. Outside
  Guix, no measured libcurl let these variables affect a `ca-file`.
- **macOS, the Apple LibreSSL.** The Apple libcurl has two TLS libraries, and
  uses LibreSSL unless `CURL_SSL_BACKEND` selects the other library.
  LibreSSL checks the keychain when a CA file fails. A server that the
  keychain trusts therefore passes, whatever your file contains. Such a
  request is refused while LibreSSL is in use, with reason
  `keychain-fallback`, and the refusal reports the TLS library. Start the
  program with `CURL_SSL_BACKEND=secure-transport`, which keeps your
  `ca-file` as the only anchor. chez-curl reads no other setting for this.

```sh
CURL_SSL_BACKEND=secure-transport scheme --libdirs src --program app.sps
```

## What a transfer reads from the environment

chez-curl never changes your environment. To find libcurl, chez-curl reads
`CHEZ_CURL_LIBCURL`, the Guix profile variables and `HOME`. It also reads
`SSL_CERT_FILE` and `SSL_CERT_DIR`. It reads all of these at the load.
libcurl and its TLS library read these variables:

| Variable | Read by | What it does |
|---|---|---|
| `http_proxy`, `https_proxy`, `HTTPS_PROXY`, `all_proxy`, `ALL_PROXY` | libcurl, for each transfer with `proxy environment`, the default | the transfer goes through the proxy that the variable specifies ([Auth and proxies](auth-and-proxies.md)) |
| `no_proxy`, `NO_PROXY` | the same | hosts that are reached directly |
| `HTTP_PROXY` | nothing | ignored |
| `SSLKEYLOGFILE` | the TLS library | writes the secrets of every transfer to the file that the variable specifies. Anyone with the file can read the traffic. Use it only to debug |
| `OPENSSL_CONF` | OpenSSL | a configuration file, which can weaken the checks of OpenSSL |
| `CURL_SSL_BACKEND` | the Apple libcurl, at the load | selects its TLS library (above) |
| `SSL_CERT_FILE`, `SSL_CERT_DIR` | the Guix libcurl, at the load | replace or add to your `ca-file` (above) |

A transfer reads no `.netrc` and no cookie file: chez-curl owns those
options, and never sets them. A request with `proxy #f` or a proxy URL reads
none of the proxy variables.
