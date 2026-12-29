# Security policy

## Supported versions

| Version | Supported |
|---|---|
| The latest release (see [CHANGELOG.md](CHANGELOG.md)) | ✅ |
| Earlier releases | ❌ |

## Reporting a vulnerability

Please report a suspected vulnerability privately, through the
[report form](https://github.com/Kiyomi-Computation-Systems/chez-curl/security/advisories/new)
on GitHub (**Security → Report a vulnerability** on this repository). Do not
open a public issue.

You can expect an acknowledgement within 7 days.

chez-curl passes C pointers to libcurl for your program, and it sends
credentials over the network. These reports are especially welcome:

- memory safety at the native boundary: a handle that is used after it is
  freed, a handle that is freed twice, or a value passed to C that does not
  fit its type;
- a secret that reaches a condition, a message or printed text: a password,
  a bearer token, a proxy password or a cookie;
- a secret that is sent where the documentation says it is not sent: for
  example, `Authorization`, `Cookie` or `credentials` sent to another
  origin after a redirect;
- a request that does not use the proxy that it names, or a redirect from
  `https` to `http` that is followed without `allow-downgrade`;
- a certificate that is accepted with `verify` at its default, or a CA file
  that is not the only trust when `ca-file` names it;
- a header, a URL or a cookie line that adds a line or a request that the
  caller did not write;
- a libcurl below the floor, or without TLS, that the load accepts.

Please include your platform, your Chez version, and the output of
`make build`, which reports the libcurl that is loaded, its version and its
TLS library. Include the smallest program that shows the problem. Do not
include real passwords, tokens or cookies.

## What is not a vulnerability

- **A flaw in libcurl itself.** Report it to the
  [curl project](https://curl.se/dev/secprocess.html), and update the
  libcurl that your program loads. chez-curl does not include a libcurl: it
  loads the libcurl of your system. The curl project lists the
  [vulnerabilities fixed in each libcurl version](https://curl.se/docs/vulnerabilities.html).
  A report about how chez-curl uses libcurl is welcome here.
- **An option set through `(curl unsupported)`.** The hatch is unsupported:
  a hatch option is set last and can change behaviour that chez-curl tested
  without it. See [The hatch](docs/hatch.md).
- **A check that you turned off.** `verify` set to `#f` accepts any
  certificate, and `allow-downgrade` set to `#t` follows a redirect from
  `https` to `http`.
- **A header that follows a redirect.** Every header except
  `Authorization` and `Cookie` is sent to the new origin, as
  [Redirects and retries](docs/redirects-and-retries.md) describes.
