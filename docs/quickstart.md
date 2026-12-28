# Quick start

From a clone to a first request.

## What you need

A threaded Chez Scheme and a libcurl built with TLS, at the versions that
[the Requirements section of README.org](../README.org) lists. Node.js is
needed only for the tests and for the test server of the examples.

## Get it

```sh
git clone --branch v0.1.2 https://github.com/Kiyomi-Computation-Systems/chez-curl.git
```

There is no build step. chez-curl is Scheme source that loads libcurl when
your program runs. `src/` contains its three libraries: `(http-client)`,
`(curl)` and `(curl unsupported)`.

## Put it on the library path

Put `src` on the library path of Chez, and nothing else:

```sh
scheme --libdirs /path/to/chez-curl/src --program app.sps
```

or set the library path one time:

```sh
export CHEZSCHEMELIBDIRS=/path/to/chez-curl/src
```

Homebrew installs Chez as `chez`. Use `chez` in place of `scheme`.

## Point it at a libcurl, when you need to

chez-curl finds the system libcurl without help: the Guix profile on Guix,
the usual library directories elsewhere on Linux, and the Apple libcurl on
macOS. To load another libcurl, set `CHEZ_CURL_LIBCURL` to its absolute path.
Check which libcurl was found:

```sh
echo '(import (curl)) (display (libcurl-info-version (loaded-libcurl)))' | scheme -q --libdirs src
```

When libcurl is refused at that load, the error reports the reason: see
[TLS and the environment](tls-and-environment.md).

## A first call

```scheme example=examples/quick-start.sps
(import (rnrs) (http-client))

(define base (cadr (command-line)))

(call-with-http-session
 (lambda (session)
   (let ((response (http-get session (string-append base "/status/200"))))
     (display (http-response-status response))
     (newline)
     (display (http-response-text response)))))
```

- `call-with-http-session` makes a session, passes the session to your
  procedure, and closes the session afterwards.
- `http-get` blocks until the response arrives, and returns the response
  whatever its status.

Run the example against the test server. In one terminal, from the root of
the clone:

```sh
node tests/origin.mjs
```

The test server prints one line, such as
`{"node":...,"http":"127.0.0.1:40001",...}`, and serves until its input ends:
Ctrl-D, or Ctrl-C. Leave it running. An example uses the address after
`"http":`. `raw` and `h2c` are other addresses, for other protocols. The
system picks each port, a new port at each start, so use the port that your
test server prints. The example takes its base URL, `http://127.0.0.1:40001`
here, with no trailing `/`, because the example adds its own path. In another
terminal:

```sh
scheme --libdirs src --program examples/quick-start.sps http://127.0.0.1:40001
```

```text output=examples/expected/quick-start.out
200
status 200
```

Against any other server, use your own URL:

```scheme fragment
(import (rnrs) (http-client))

(call-with-http-session
 (lambda (session)
   (display (http-response-status (http-get session "https://example.com/")))))
```

## Running the tests

The suites need two submodules: a pinned SRFI library, and jsonparse, which
one example uses. The suites also need Node.js, `openssl` and GNU `timeout`:

```sh
git submodule update --init --recursive
make test
```

`make help` lists every target. On a Guix host, `scripts/guix-env make test`
runs the suites in a pinned container.

## Next

- [The high level](high-level.md): sessions, verbs, bodies, forms, multipart.
- [Errors](errors.md): what a call raises, and how to catch it.
- [The index of the docs](README.md): every page, and the examples.
