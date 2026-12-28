# chez-curl

An HTTP client for [Chez Scheme](https://cisco.github.io/ChezScheme/), built
on [libcurl](https://curl.se/libcurl/).

chez-curl has two levels. A program may use either level, or both:

- **`(http-client)`, the high level.** A session, and one call per request:
  `http-get`, `http-post` and the other verbs. The high level follows
  redirects by the rules of `(http-client)`, not the rules of libcurl. It
  retries by a policy that you set, keeps cookies, and streams in both
  directions.
- **`(curl)`, the low level.** A request is data. An engine runs the request
  on a separate thread and returns a token. You read the response from the
  token. `(http-client)` is built on `(curl)`.

## Ideas to keep in mind

- **A status is data.** A 404 or a 503 is a response, not an error. A call
  raises when the call was refused, when its transfer failed, when a response
  passed a limit that you set, and when the call met a redirect that it will
  not follow ([Errors](errors.md)).
- **One engine thread runs many requests.** Many requests at the same time
  need no thread per request. Use a group, or many tokens, on your one
  thread.
- **What you pass is checked before it is sent.** A refusal reports the field
  and the reason, and never your password or your cookie.
- **Close what you open.** A session, an engine and a cookie jar own native
  objects. `call-with-http-session` closes its session for you.
- **The libcurl version changes the behaviour** in a few places, and each
  place is listed.

## The pages

- [Quick start](quickstart.md): from a clone to a first request.
- [The high level](high-level.md): sessions, verbs, responses, bodies,
  forms, multipart, params, timeouts and limits.
- [Headers and JSON](headers-and-json.md): setting the headers of a request,
  reading the headers of a response, and calling a JSON API.
- [Redirects and retries](redirects-and-retries.md): what a call follows, and
  what a policy retries.
- [Auth and proxies](auth-and-proxies.md): credentials, and proxies by URL
  and by the environment.
- [Cookies](cookies.md): the cookies of a session, and jars.
- [Choosing the HTTP version](http-version.md): HTTP/1.1, HTTP/2, and prior
  knowledge.
- [Streams](streams.md): reading a response as it arrives, and sending a
  body as it is produced.
- [Groups](groups.md): many calls at the same time on one thread.
- [The low level](low-level.md): engines, requests, tokens, mailboxes, and
  URLs.
- [Errors](errors.md): each condition type and reason, and how to handle one.
- [TLS and the environment](tls-and-environment.md): CA files, the
  environment variables that are read, and how libcurl is found.
- [What varies by libcurl](libcurl-versions.md): every behaviour that differs
  by version, as measured.
- [The hatch](hatch.md): `(curl unsupported)`, for libcurl options that
  chez-curl does not wrap.
- [Reference](reference.md): every export, its type, and what it raises.

## The examples

[`examples/`](../examples) contains eleven small programs that you can copy
from. Each example calls the test server, `tests/origin.mjs`, a Node program
in this repository. Start the test server first, in a separate terminal, and
leave it running. The test server prints one line of addresses, with a new
port at each start. An example uses the address after `"http":`. Do not use
the address of `raw` or of `h2c`: those addresses are for other protocols.

Run an example from the root of the repository, with its base URL: `http://`,
then that address, with no trailing `/`, because each example adds its own
paths. Only `json-api.sps`
needs jsonparse, a submodule ([Headers and JSON](headers-and-json.md#a-json-api)).
It runs as `scheme --libdirs src:build/scheme-libs --program examples/json-api.sps URL`.

```sh
node tests/origin.mjs        # first: prints {"node":...,"http":"127.0.0.1:PORT",...}; Ctrl-D ends it
scheme --libdirs src --program examples/quick-start.sps http://127.0.0.1:PORT
```

| Example | What it shows |
|---|---|
| [`quick-start.sps`](../examples/quick-start.sps) | one `http-get` |
| [`form-and-params.sps`](../examples/form-and-params.sps) | params on a query, and a form as a body |
| [`json-api.sps`](../examples/json-api.sps) | headers on a session and on a call, and a JSON API, with jsonparse; only this example needs `make deps`, and `src:build/scheme-libs` as its library path |
| [`multipart.sps`](../examples/multipart.sps) | a multipart body of a string, bytes and a file |
| [`session-retries.sps`](../examples/session-retries.sps) | the defaults of a session, a redirect, and a retry policy |
| [`stream-download.sps`](../examples/stream-download.sps) | a response read from a port as it arrives |
| [`stream-upload.sps`](../examples/stream-upload.sps) | at the low level, a body put one piece at a time |
| [`group.sps`](../examples/group.sps) | `http-parallel`, and a request group |
| [`cookie-jar.sps`](../examples/cookie-jar.sps) | at the low level, a cookie jar: kept, sent, read out, loaded |
| [`errors.sps`](../examples/errors.sps) | a status as data; a timeout, a body that is too large, and a refused request |
| [`engine-and-tokens.sps`](../examples/engine-and-tokens.sps) | at the low level, an engine, tokens and a mailbox |

`make test` runs every example twice against one test server, and compares
the output of each run with [`examples/expected/`](../examples/expected).
