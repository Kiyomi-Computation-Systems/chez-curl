# libcurl 8.24.0's advisories, read against chez-curl

Read on 2026-12-29, the day after 0.1.3, at the maintainer's ask. curl 8.24.0 came out on
2026-12-09 with 19 advisories; 8.23.0, the current lane's, is affected by them. Sources:
curl.se's `docs/vuln.json`, `docs/releases.csv`, each advisory's page, and the two fix commits.

## The three that touch what the binding does

| CVE | Verdict | Why |
|---|---|---|
| CVE-2026-111480, pause from inside a callback (8.7.0 to 8.23.0) | not reachable | The fix, curl `e88cd7e1`, guards a nested `curl_easy_pause` made from inside a callback during a flush. `src/` calls `curl_easy_pause` in one place, the engine's resume step (`engine.sls`, `resume!`), between performs. The callables pause by returning the pause code. No export reaches the call or a debug callback. |
| CVE-2026-94266, credentials in `CURLINFO_EFFECTIVE_URL` (7.62.0 to 8.22.0) | not reachable | The leak needs `.netrc` credentials and a redirect libcurl follows. `NETRC` and `FOLLOWLOCATION` are both in `owned-option-names`, which the hatch refuses and `test-transfer` writes out. |
| CVE-2026-92392, HTTP/2 upload use-after-free (8.12.0 to 8.22.0) | libcurl's alone | Fixed in 8.23.0 and 8.20.2. Guix's 8.20.0 is affected. |

Read as not applying by default, from their summaries alone: the GnuTLS OCSP staple one
(`SSL_VERIFYSTATUS`, which `src/` never sets), the upload reader after a failed redirect (a
handle reused for a non-HTTP transfer), the cookie jar file one, and those for Schannel,
wolfSSL, SCP, libssh2, SMTP and IMAP, HTTP/3 through an HTTP/2 proxy, and the curl tool.

## The side effect: the effective URL

The fix for CVE-2026-94266, curl `7a6bd027`, removes the user and the password from every
effective URL, the caller's own too.

- **Through the binding, Guix's 8.20.0, in the container:** a request to
  `http://alice:s3cretPW@127.0.0.1:PORT/status/200` gave `curl-response-effective-url`
  `"http://alice:s3cretPW@127.0.0.1:PORT/status/200"`, and `http://alice@…` gave the user.
  `http-response-url` gave the same URL, and kept the userinfo across a 302 within the origin
  ([http-response-url.sps](http-response-url.sps), run by [run.sh](run.sh) from the
  repository's root; the low-level probe was the same program with `(curl)`'s calls).
- **The curl tool, upstream's `curlimages/curl` images,** `-w '%{url_effective}'` against a
  local server, for `http://alice:s3cretPW@127.0.0.1:48917/ok.txt`:

  | Version | Printed |
  |---|---|
  | 7.85.0, 8.5.0, 8.20.0, 8.22.0 | `http://alice:s3cretPW@127.0.0.1:48917/ok.txt` |
  | 8.23.0, 8.24.0 | `http://127.0.0.1:48917/ok.txt` |

- **Not measured:** Apple's 8.7.1, Ubuntu's own 8.5.0, and 8.23.0 through the binding.

**Decided by the maintainer, 2026-12-29:** document the difference and leave the code alone.

## Still to do

Move the current lane to 8.24.0: the pin in `scripts/ci/build-curl.sh`, and measured rows in
the five `tests/known-*.sexp` tables. A by-version test of the effective URL belongs there.
