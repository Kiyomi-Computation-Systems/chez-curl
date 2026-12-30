# Progress ledger

Where chez-curl stands. Read it with [global-constraints.md](global-constraints.md)
before starting slice work. When a slice merges, update **Now** and add a
close-out under **Close-outs**, newest first.

## Now

- **0.1.3, a documentation and packaging release:** **done on 2026-12-28,** merged as PR #73
  (`bc00761`) and tagged `v0.1.3` on it, signed and annotated. The tag's push deployed the
  site, and its GitHub Release is the latest. The libraries are 0.1.2's. **It is submitted to
  Akku,** queued at akkuscm.org at 20:19 EST, and not yet listed. Still to come, once it is
  listed: an install from the index, then the docs' Akku lines. Its close-out is below.
- **Akku is prepared for** ([ADR-0043](decisions/0043-akku-is-prepared-for.md)): asked for by
  the maintainer on 2026-12-28. `.akkuignore` lists `site`, `tests` and `vendor`, akku 1.2.0 is
  in the container, built by `manifest.scm` since the pinned Guix has 1.1.0, and `make check-akku` installs the package as a consumer would. 0.1.3
  is the first release published with it.
- **The docs are in plain language:** PRs #69 (`437f89d`) and #70 (`784f2f1`), merged on
  2026-12-28, reworded README.org and every page of `docs/` for readers who are not native
  English speakers, and added CONTRIBUTING.md, whose "Writing the docs" holds the rules. The
  live site shows them from the next `v*` tag.
- **A docs site, Releases and archives** ([ADR-0042](decisions/0042-a-docs-site-and-github-releases.md)):
  **decided by the maintainer, 2026-11-14,** each the recommended option, from a reading of
  circuit's site and releases, the newest in the family. `docs/` is rendered by circuit's
  generator, with chez-cmark-gfm from the locked Akku archive, and served on GitHub Pages,
  first deployed from v0.1.2, a docs release. Every tag gets a GitHub Release, and
  `v0.1.0`'s and `v0.1.1`'s come first. From v0.1.2 on, a release archive leaves out
  `.plans/` and `AGENTS.md`. Akku is still out. **The Releases for `v0.1.0` and `v0.1.1`
  are published,** on 2026-11-14, `v0.1.1` the latest; their close-out is below. **The site
  is merged** as PR #66 (`473f1f2`), after the records as PR #65 (`ce14953`), and **Pages is
  on**, built from GitHub Actions, its `github-pages` environment taking `main` and `v*`
  tags.
- **0.1.2, a documentation release, the docs site:** **done on 2026-11-14,** merged as PR #67
  (`15197e8`) and tagged `v0.1.2` on it, signed and annotated. The tag's push deployed the
  site, live at <https://kiyomi-computation-systems.github.io/chez-curl/>, and its GitHub
  Release is the latest. The libraries are 0.1.1's. Its close-out, and the site's, are below.
- **0.1.1, a documentation release:** **done on 2026-11-13,** merged as PR #59 (`79c6ced`) and
  tagged `v0.1.1` on it, signed and annotated. The libraries are 0.1.0's; the docs PR #58
  (`c0bb0d2`) is its change. `test-manifest` now holds README.org's and the quick start's
  clone lines to `Akku.manifest`'s version's tag, so a release bumps them with the manifest
  and the changelog, or fails. Its close-out is below.
- **M8, multipart, the header cap, the docs and v0.1.0:** **done on 2026-11-11.** Its six slices
  are merged (PRs #50 to #55): the memory job in two, the header cap, multipart, the docs, headers
  and JSON, and the release, per the [M8 plan](2026-11-06-m8-plan.md), merged as PR #49
  (`74d7aca`). A sweep of the comments followed as PR #56 (`ecfdbf1`), and `v0.1.0` is tagged on
  it, signed and annotated. The Mac ran `make test` on every slice. The repository has been public
  since 2026-11-08. Their close-outs are below.
  - **Decided by the maintainer, 2026-11-11,** each the recommended option: the comments in
    `src/` and `tests/` speak to a developer, a bare ADR number kept as a pointer to why; test
    names, printed messages and the tables' `where` strings keep their wording for now; no Mac
    run for that sweep, since no code changed; then the tag, on its squash.
  - **Decided by the maintainer, 2026-11-10,** the recommended option where one was given: the
    repository stays public; v0.1.0 is the tag alone, no GitHub Release and no Akku; a Linux
    arm64 lane, free in a public repository, waits past M8, so 0.1.0 claims Linux amd64 and macOS
    arm64 as planned (ADR-0038, amended 2026-11-10).
  - **Carried past M8:**
    - a Linux arm64 lane (ADR-0038, amended 2026-11-10);
    - M7's still carried, under M7 below: the curl bug report, slice 1's floor flake, and #47's
      fix round's six minors;
    - no `.akkuignore`, which both siblings have, for when Akku is decided;
    - two timing bounds the memory gate broke on slow runners, each passing on a rerun
      (0.1.1's close-out): `test-engine`'s second stop "at once", under 50 ms, which took 52;
      and `call-with-origin`'s 5,000 ms wait for the origin's announcement, whose line came
      after it;
    - what the comment sweep left: about 50 test names and printed messages that still cite
      plans, slices or reviews, the tables' `where` strings, and the comments in `scripts/`, the
      `Makefile` and `.github/`.
  - **Decided by the maintainer, 2026-11-08,** each the recommended option: a slice before the
    release, headers and a JSON API, so 0.1.0's docs hold it; jsonparse as one pinned submodule,
    byte-machine nested in it, a dependency of one example alone; one page, Headers and JSON.
  - **Decided by the maintainer, 2026-11-06,** each the recommended option, from three read-only
    surveys and three probes on the five Linux libcurls ([`research/m8/`](research/m8/)):
    - the scope ([ADR-0038](decisions/0038-m8s-scope.md)): parts in memory and files by path; a
      fixed cap of chez-curl's own; the siblings' docs, no site; a tag in the private repository,
      amended 2026-11-10, now that it is public; the platforms that ran;
    - the memory job split in two, each gating every pull request (ADR-0014, amended);
    - libcurl's form type, a caller's refused; strict part bytes, `MIME_OPTIONS` owned; regular
      files, resolved at submit; mime probed at load
      ([ADR-0039](decisions/0039-a-multipart-body.md));
    - 1,000 header lines and 102,400 bytes a transfer
      ([ADR-0040](decisions/0040-a-cap-on-response-headers.md)).
  - **An adversarial review of the plan** (Opus, read-only): no blocker, ten majors and twenty
    minors, each answered in the plan (§12). Among them: the submit's file check opened the file
    inside the high level's critical sections, where a blocked open stalls every thread; a path
    re-resolved at each submit met a later `chdir`; and a FIFO swapped in after the engine's
    check holds the engine for ever. **The maintainer then chose,** each the recommended option:
    a path resolved once and checked by `stat` on the caller's side, the engine opening it; and
    the FIFO window recorded (ADR-0039, amended). Its three probes, which I reran, are kept in
    [`research/m8/review/`](research/m8/review/).
  - **The Mac ran the three probes, 2026-11-06,** against Apple's 8.7.1, every process exiting
    0: they revise no decision, and fill the plan's 8.7.1 rows (§9). The cap's refusal ends an
    HTTP/2 transfer 56 there, not 23, which its recorded reason covers.
- **M7, HTTP/2, cookies, auth and proxies:** **done on 2026-11-05.** Its four slices are merged
  (PRs #42 to #45): the HTTP version, server credentials, a proxy given by URL and the cookie
  jar, per the [M7 plan](2026-11-02-m7-plan.md), merged as PR #41 (`c238fe7`). The Mac has run
  `make test` and `make check-variadic` on slice 4 (the plan, §8). Their close-outs are below.
  - **Decided by the maintainer, 2026-11-02,** each the recommended option, from two read-only
    surveys and four probes on the five Linux libcurls
    ([`research/m7/`](research/m7/)):
    - the scope ([ADR-0033](decisions/0033-m7s-scope.md));
    - prior knowledge for `http://` alone, and no `PIPEWAIT`
      ([ADR-0034](decisions/0034-the-http-version-and-connection-sharing.md));
    - the jar is a `curl_share` of cookies on the engine's thread
      ([ADR-0035](decisions/0035-the-cookie-jar-is-libcurls-shared.md));
    - a credentials field, refused beside URL userinfo; one scheme; a stream takes Basic or Bearer
      alone ([ADR-0036](decisions/0036-credentials-and-one-auth-scheme.md));
    - a named proxy takes every transfer, its credentials in its URL, a caller's
      `Proxy-Authorization` refused ([ADR-0037](decisions/0037-a-proxy-given-by-url.md)).
  - **An adversarial review of the plan** (Opus, read-only): no blocker, eleven majors and sixteen
    minors, each answered in the plan (§11) and three ADRs amended. Among them: credentials wrote
    headers of their own through CR LF; credentials beside a caller's `Authorization`; `AWS_SIGV4`
    as `HTTPAUTH`'s twin; and the jar's close crossing a submit. Its probe, which I reran, is kept
    in [`research/m7/review/`](research/m7/review/).
  - **The maintainer's answers to four of the plan's questions,** each the recommended option: a
    request with a jar refuses a caller's `Cookie` or `Host` header; a proxy URL with no port gets
    its scheme's; an `https://` origin through an `https://` proxy is refused on Ubuntu's 8.5.0
    with GnuTLS; `credentials` is one tagged key (the plan, §9).
  - **The Mac ran the four probes, 2026-11-02,** against Apple's 8.7.1, every run exiting 0: they
    revise no decision, and fill the plan's 8.7.1 rows (§7).
  - **Carried past M7:** four fixed and one settled by PR #47 (`fbc6fce`), whose close-out is
    below. Still carried:
    - the curl bug report on the unterminated head, drafted for the maintainer to file
      ([draft](research/m7/slice4/verify/curl-bug-report.md));
    - slice 1's floor flake, which has not recurred in ten floor runs since; the cap on response
      headers, taken into M8, is built (M8 slice 2);
    - from #47's fix round: the public URL functions run with their caller's interrupts, as their
      header says; `string-pairs`' and `list-within`'s `assertion-violation?` guards read a
      handler's `&assertion` raised inside `length` as "not a list"; a call copies its URL
      before the checks, a primitive that holds a Ctrl-C 23 ms at 8 M chars; 8.5.0 stalled to its
      timeout on a request whose URL passed about 131 KB, cause unknown; test-origin-tls's idle
      keep-alive probes missed the stop once under five gate containers at once; and a step
      sweep's evidence in test-call-checks failed once under a mutant that moved its ticks.
- **CI is green.** PR #39 (`80bb2a9`) fixed the four suites CI's first runs failed, and its
  runs at `1a8fcb5` and `c080ca3` passed all eight jobs. Its close-out is below. `main`'s push
  run at `088eddd`, slice 4's merge, passed all eight too. A pull request or a push to `main`
  whose changes are all in `.plans/`'s own files or `.plans/research/` now runs no CI (PR #40);
  a change to `.plans/decisions/` still runs every job, since test-collect-safe reads the
  records.
- **M6, streaming bodies and backpressure:** **done on 2026-11-01.** Its three slices are merged
  (PRs #36 to #38), per the [M6 plan](2026-10-29-m6-plan.md), merged as PR #35 (`46c1f3c`), and
  the Mac has run `make test` on slice 3 (the plan, §7). Their close-outs are below.
  - **The plan measured first** ([`research/m6/`](research/m6/)):
    - a C probe whose loop steps as the engine does, 30 cases on the five Linux libcurls, two
      runs each ([`pause/`](research/m6/pause/));
    - ten cases of Chez's custom ports ([`ports/`](research/m6/ports/));
    - a reading of libcurl's source and changelog from 7.85.0 to 8.23.0, Apple's 8.7.1 among
      them, not measured ([`source-reading.md`](research/m6/source-reading.md)).

    Pause and resume work both ways on all five, and backpressure reaches the server over
    HTTP/1.1. The engine must own what libcurl does not do alike:
    - Ubuntu's 8.5.0 spins its poll at 100% of a core while a transfer is paused;
    - 7.85.0 and 8.5.0 lose a refusal made inside a replay;
    - a body short of its length stalls on 7.85.0 and 8.5.0;
    - libcurl's own resend fails a streamed body with 65.
  - **The plan's decisions, by the maintainer, 2026-10-29,** each the recommended option:
    - a stream is a request's key and the token's operations
      ([ADR-0030](decisions/0030-streams-are-request-keys-and-token-operations.md), new), with
      HTTP/2's memory below the token documented;
    - `call-with-response-port` hands PROC the response and a port; a producer thunk is a call's
      `body`; `timeout-ms` bounds the whole call, reading included
      ([ADR-0031](decisions/0031-the-high-levels-streams.md), new);
    - a streamed body is sent at most once
      ([ADR-0032](decisions/0032-a-streamed-body-is-sent-at-most-once.md), new, amended after
      the review);
    - the engine paces a poll that spins (ADR-0012, amended).
  - **An adversarial review of the plan** (Opus, read-only), before it merged: one blocker,
    eight majors and a set of minors, each answered in the plan (§10) and its records. The
    blocker: libcurl rewinds a body before its next attempt, so the prerequest callable the
    at-most-once rule rested on never saw a resend; a seek callable now refuses it. I checked its
    log lines and its citations, and reran its probe, which is kept in
    [`research/m6/review/`](research/m6/review/).
  - **A second review, of those revisions** (Opus, read-only): the blocker's fix closed, and four
    new majors, each answered. Among them: the lent take, and a put committed after its hold,
    each lost a resume, which its models measured and I reran
    ([`research/m6/review2/`](research/m6/review2/)); and a 301 or 302 keeps a `put`'s body,
    which the at-most-once rule had covered only for a 307 or 308.
  - **The Mac ran the pause probe, 2026-10-29,** on the plan's PR, against Apple's 8.7.1, every
    case exiting 0 (the plan, §2.4). Two of the source's readings were worse than read: 8.7.1
    ignores a failed rewind and resends a streamed body from its middle, which only the
    prerequest callable sees; and one HTTP/2 stream's trouble fails its whole connection, a
    paused stream beside an active one filling libcurl's 64 MiB cap, or a write callback's error,
    the body limit's among them (curl #13292). **Decided by the maintainer, the recommended
    option:** on 8.7.0 and 8.7.1 the engine does not multiplex (ADR-0030, amended).
  - **Closed from M5's carried list:** the curl bug report on 8.23.0's dead-connection reuse;
    curl fixed it after 8.23.0 (ef6b17cf).
- **M5, the high level:** **done on 2026-10-29.** Its four slices are merged (PRs #30 to #33),
  per the [M5 plan](2026-10-27-m5-plan.md), merged as PR #29 (`a66ef78`), and the Mac has run
  `make test` on slice 4, 32 of 32 (the M5 plan, §9). Their close-outs are below.
  - **The plan measured first** ([`research/m5/redirect-url/`](research/m5/redirect-url/)),
    through a C probe that made each transfer as the engine does, `FOLLOWLOCATION` off, on five
    libcurls: Guix's 8.20.0 in the container, and in Docker 7.85.0, Ubuntu's 8.5.0 with OpenSSL
    and with GnuTLS, and 8.23.0, 62 cases each. `CURLINFO_REDIRECT_URL` moves with the version: 7.85.0
    and 8.5.0 give it for a 3xx alone, 8.20.0 and 8.23.0 for any status with a `Location`;
    8.23.0 drops credentials from it; and every version hands back unparsed what `curl_url_set`
    refuses. Where it is a parsed URL, it is `curl_url_set`'s resolution of the first
    `Location`. So M5 resolves that header's bytes itself (ADR-0008 and ADR-0023, amended
    2026-10-27).
  - **The plan's decisions, by the maintainer, 2026-10-27,** each the recommended option: the
    verbs carry the `http-` prefix; every call takes an explicit session; a body is bytes, a
    string or a form, with `params` for the query, and no JSON
    ([ADR-0025](decisions/0025-the-high-levels-surface.md), new); retries are off unless a
    session or a call asks ([ADR-0026](decisions/0026-retries-off-unless-asked.md), new); and,
    after the review below, a redirect from `https` to `http` is refused unless the caller
    allows it ([ADR-0027](decisions/0027-no-downgrade-unless-allowed.md), new).
  - **An adversarial review of the plan** (Opus, read-only), before it merged: one blocker,
    twelve majors and sixteen minors, each answered in the plan and its records. The blocker: a
    group that recovered a lost notice by reading `curl-token-done?` could step a token twice,
    and send a `post` twice; each token is now stepped once, from a set. Among the majors:
    libcurl itself resends any method on a dead reused connection, so "off" means chez-curl adds
    no attempt; on 8.7.x every transfer carries `#f`, so a `post` is never retried there; Chez's
    `random` draws one sequence in every process; a Latin-1 host comes back raw from
    `curl_url_get`, and is now refused, not decoded; `Host` and `Proxy-Authorization` are
    dropped across origins; and the downgrade, put to the maintainer. I checked its citations
    in the code and in curl's source, and reran its probes, which are kept in
    [`research/m5/review/`](research/m5/review/).
  - **Carried past M5** (the M5 plan, §10): why a timeout's 28 came 1,014 ms late once
    (ADR-0019); the stall checks on macOS; the Mac's Node not exiting when its FIFO stdin
    closes; a curl bug report on 8.23.0's dead-connection reuse; Apple's
    `OPENSSL_X509_TEA_DISABLE=1` (ADR-0024); slice 1's guard around a call's request building,
    which turns a handler's continuable raise there into a compounded one, and an engine's
    expiry there into `(curl)`'s re-entry refusal; `test-mailbox`'s deliver-escape child, which
    failed once under load; and CI has still never run.
- **M4, the public records and the asynchronous API:** **done on 2026-10-27.** Its four slices
  are merged (PRs #25 to #28), per the [M4 plan](2026-10-26-m4-plan.md), and the Mac has run
  slice 4 (the M4 plan, §9), on `main` at `a66ef78`: `make test` passed 25 of 26 and printed
  test-unsupported's 8.7.1 blob row, added on `feat/m5-slice-1`; the hatch's sets, with Apple's
  LibreSSL and with SecureTransport; and 8.7.1's options table, 8.5.0's and
  `SERVER_RESPONSE_TIMEOUT_MS` (ADR-0009 and ADR-0018, amended 2026-10-27). Their close-outs
  are below.
  - **Carried into M5** (the M5 plan, §10): why a timeout's 28 came 1,014 ms late once
    (ADR-0019, amended 2026-10-25); the stall checks on macOS; the Mac's Node not exiting when
    its FIFO stdin closes; a curl bug report on 8.23.0's dead-connection reuse; accepting
    Apple's `OPENSSL_X509_TEA_DISABLE=1` in place of the keychain refusal, once when LibreSSL
    reads it is measured (ADR-0024, amended 2026-10-27); and CI has still never run.
- **M3, the engine:** **done on 2026-10-26.** Its three slices are merged (PRs #19, #20 and
  #21), PR #22 moved CI's `current` lane to curl 8.23.0, and the Mac has run both
  (M3 plan, §7). Their close-outs are below.
- **M2, one blocking request, plaintext and TLS:** its three slices are merged (PRs #13, #16
  and #17). Slice 3's close-out is below.
  - **M2 is done:** its last owed item, the Mac's first `test-transfer-tls` on
    SecureTransport, passed all 55 checks on 2026-10-26 (ADR-0018, amended). Its answer to
    clearing `CAPATH`, `CURLE_OK` or `CURLE_NOT_BUILT_IN`, the transfer takes either, so the
    run does not say which.

  M1 (brief §7) is built: PRs #10 and #11. M0 (brief §8) is built.
- **The Mac's run, 2026-10-23,** on the maintainer's M1:
  - the setup: macOS 26.7.1, Homebrew's Chez as `tarm64osx`, Apple's libcurl 8.7.1, and
    Node 20.10.0 through asdf;
  - `make check-variadic`: all 19 steps ok, and every arm64 step failed on its planted
    binding, by name (ADR-0001, amended);
  - `make test` on `main` at `ed217dc`: 18 of 20. `test-drift` and `test-url` lacked rows for
    8.7.1, which are now added;
  - so these have now run on macOS: the prototype check on Apple's SDK headers,
    `test-variadic`, `test-check-nothreads`, Node 20.10.0, and the drip's own-arrival check;
  - it needed `NODE="$(asdf which node)"`, because asdf 0.15's shim writes to stderr on every
    call (`traps.md`).
  - **Then `make test` on `mac/arm64-gate`** (PR #15, on top of #14): 20 of 20. So the two
    rows pass there, and so do #14's probe read and stop/continue checks under macOS's
    kqueue.
  - **The TLS checks there ran OpenSSL 3.6.3,** the first `openssl` on its `PATH`, not
    `/usr/bin/openssl`'s LibreSSL 3.3.6.
  - **With `OPENSSL=/usr/bin/openssl`, 17 checks failed:** LibreSSL's `s_client` polls
    stdin, and macOS's poll does not support `/dev/null`, so it exited 1, `poll error`.
    `s-client` now hands it an empty pipe (ADR-0005, amended). It passed on Linux with
    OpenSSL 3.5.7 and 3.0.13 and LibreSSL 3.3.6. Then on the Mac, with its LibreSSL,
    `test-verify`, `test-origin-tls` and `test-curl-testing` passed: 21, 88 and 276 checks.
- **Done:** slices 1 to 6 of the [harness plan](2026-10-04-harness-plan.md) (§6):
  - slice 1, the container and the Makefile skeleton;
  - slice 2, the test harness
    ([ADR-0015](decisions/0015-test-harness-and-scheme-dependencies.md));
  - slice 3, loading (ADR-0001, ADR-0002, ADR-0003, ADR-0007, all amended), with its
    [mutation log](loading-mutation-log.md);
  - slice 4, constants and layouts (ADR-0001, ADR-0007 and ADR-0013 amended, ADR-0016
    new), with its [mutation log](constants-mutation-log.md);
  - slice 5, the memory gate and CI (ADR-0014 amended), with its
    [mutation log](memory-ci-mutation-log.md);
  - slice 6, which closes M0: the variadic bindings, the binding-macro routes closed,
    `make dev` and `make clean` (ADR-0001, ADR-0007, ADR-0008 and ADR-0013 amended), with
    its [mutation log](variadic-mutation-log.md).
- **macOS runs:** on 2026-10-16, the first, with 13 suites, after a fix: a bare `mktemp -d`
  ignored `TMPDIR` there (`traps.md`). On 2026-10-23, the run above. Both were on Apple
  arm64. Linux on arm64 and macOS on amd64 have not run.
- **The flaky `reset-mid-body` row was the probe, not the origin** (ADR-0005, amended
  2026-10-23). libuv before 1.52, which Node 20.10.0 bundles, reports a reset as an end when
  it arrives with the last data. The probe now reads its socket's fd once on each
  end, and both origin suites stop the probe across a last write and a reset. Without the
  fix, that check failed on Node 20.10.0 in 2 runs of 2.
- **CI first ran on PR #38, 2026-11-01.** Every job of PRs #8 to #15 had been "not started
  because recent account payments have failed or your spending limit needs to be increased".
  Its last run there passed six jobs of eight: Chez built from its tarball, a real
  `--nothreads` Chez, the floor at 7.85.0, GnuTLS and both disabled-API lanes; the memory lane
  ran every suite under Ubuntu's Valgrind 3.22 with 0 errors. Its failures, and their fixes,
  are in PR #39's close-out below.
- **Decided for M2,** by the maintainer:
  - curl's URL verdicts vary by version, so the URL suite holds shared answers and a row
    per libcurl version (ADR-0008, amended 2026-10-19);
  - one checked wrapper owns every copy between a bytevector and foreign memory;
  - the counters become the leak gate, since Valgrind cannot see Chez's heap (ADR-0001,
    ADR-0014, amended).
- **Settled before slice 5:** the leak in the container. Loading libcurl there loses one
  block in Guix's glibc, and Ubuntu 24.04 loses nothing (`traps.md`). ADR-0014 now allows
  one suppression for it, passed in the container only.
- **No record is Proposed.** ADR-0013, the last, was accepted from spike E1 (M3 slice 1).
- **Settled for M3:** a first reference to `(curl)` from a second thread, made while the load
  runs, raises `cyclic dependency`. An engine loads first (ADR-0002, amended 2026-10-24).

## Close-outs

### 2026-12-28 — 0.1.3 (PR #73, `bc00761`), tagged `v0.1.3`, released and submitted to Akku

- **Asked by the maintainer, 2026-12-28,** step by step: the docs sweep, "lets prep for Akku",
  a SECURITY.md, a critical read of the open issues, then the release PR, "sign the tag and
  push it", "create GH release" and "publish to akku".
- **What 0.1.3 carries,** none of it under `src/`:
  - the plain-language docs: PR #69 (`437f89d`), README.org, the 15 guide pages, the examples'
    comments and a new CONTRIBUTING.md; and PR #70 (`784f2f1`), `docs/reference.md`, its 76
    signature blocks unchanged. An Opus reviewer compared old and new text before each PR;
  - the Akku preparation, PR #71 (`5ec78b2`, ADR-0043), which also fixed issue #62:
    `scripts/guix-env` takes `GUIX_ENV_DRY_RUN` only when it is `1`, and `check-akku` requires
    a marker the install writes last;
  - SECURITY.md, PR #72 (`b6d0085`), with private vulnerability reporting, secret scanning and
    push protection turned on in the repository's settings.
- **Built in #73:** CHANGELOG.md's `[0.1.3]`, dated 2026-12-28, with its link references;
  `Akku.manifest` at 0.1.3; the clone lines of README.org and the quick start at `v0.1.3`.
- **Checked:** in the container, `make test` passed 47 of 47, and `check-site`, `check-help`
  and `check-floors` passed. `make check-akku` passed on the branch and again on `bc00761`.
  The Mac was not run: no code changed since 0.1.2.
- **CI:** #73 passed 10 of 10
  ([52406393805](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/52406393805)).
- **The release, in order:**
  - the squash `bc00761` (pinned to `75082cc`), with no diff from the branch;
  - the tag `v0.1.3`, tag object `db94c17`, annotated and signed with the release key, a good
    signature by `git tag -v`, pushed alone, while `main`'s push run was still going;
  - the tag's Pages run passed
    ([52409910433](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/52409910433)),
    and the live quick start clones `--branch v0.1.3`;
  - the tag's CI run passed 10 of 10
    ([52409910480](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/52409910480));
  - `main`'s push run
    ([52409441672](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/52409441672))
    failed `memory-1` once on the carried bound, `test-engine`'s second stop "at once", which
    took 52 ms, and passed on a rerun of that job.
- **The GitHub Release** (release 501625449): from the tag with `--verify-tag`, a draft
  first, its notes `[0.1.3]`, 945 bytes, read back equal, then published as the latest. Its
  two links, to CONTRIBUTING.md and SECURITY.md, name `blob/v0.1.3/`.
- **The Akku publish** ([research/v0.1.3/](research/v0.1.3/README.md)), by chez-sqlite3's
  steps, with the container's akku 1.2.0 run on the host:
  - a fresh clone of the public URL at `v0.1.3` is `bc00761`, the tag's signature the release
    key's;
  - the host's default secret key is another key, so a `gpg` wrapper named the release key,
    proved by a signature through it and a failed one without it;
  - a dry run wrote the record: the `https` URL, `(tag "v0.1.3")` and the revision `bc00761`;
  - the publish script answers `y` only for that record, and was watched both ways;
  - the first publish signed and then timed out, akkuscm.org unreachable; the second, at
    20:19 EST, was queued. The record is byte-equal to the dry run's.
  - **Not listed yet:** the package's page answered 404 and the index held no entry.
- **Issue #60, measured** ([its comment](https://github.com/Kiyomi-Computation-Systems/chez-curl/issues/60#issuecomment-8167010537),
  `research/v0.1.3/issue-60/`): the gate does pass a child that leaks, but with Valgrind
  following children through the 18 suites that spawn them, 395 of 401 Chez processes were
  clean, three leaked by design, one was the probe's own artefact, and two `origin-child`
  runs wrote no summary. It stays open, and did not hold the release.
- **Learned:**
  - `check-akku` first trusted an exit status from a launcher that can exit 0 without running
    anything, the hole issue #62 described. A check that runs through `scripts/guix-env` needs
    a positive sign from inside the container.
  - The sibling's `.akkuignore` lacked `vendor`: only a check that copies the submodules in
    shows the 1,244 files a recursive clone would install.
  - #72's CI ran on the `main` before #71, and the two met first on `main`'s push run, which
    passed.
  - CHANGELOG.md's `[Unreleased]` held one entry at release time, where three PRs had
    user-visible changes. An entry belongs in the PR that makes the change.
- **Carried:** issues #60, #61, #63 and #64; the install from Akku's index and the docs' Akku
  lines, once the package is listed; `make check-akku AKKU_ENV=` on the Mac, unrun.
- **Agents:** one Opus reviewer for #70's text, 161,588 tokens in 87 s, which found six
  changes of meaning, all fixed. #69's reviewer's figures are not recorded here.

### 2026-11-14 — 0.1.2, the docs site (PR #67, `15197e8`), tagged `v0.1.2`, deployed and released

- **Asked by the maintainer, 2026-11-14:** "make the release PR and merge it, then push the
  tag to deploy the site and follow up with the close out", after Pages was turned on at
  their ask (the site's close-out, below).
- **Built:**
  - CHANGELOG.md's `[0.1.2]`, dated 2026-11-14, from `[Unreleased]`, with its link references;
  - `Akku.manifest` at 0.1.2, and the clone lines of README.org and the quick start at
    `v0.1.2`;
  - README.org's Documentation linking the site;
  - the ledger.
- **Checked:** in the container, `make test` passed 47 of 47 (`test-manifest` 71, `test-docs`
  46), and `check-site` passed. The Mac was not run: no code changed since #66, which it ran.
- **CI:** #67 passed 10 of 10 ([run 43653492571](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/43653492571),
  `research/v0.1.2/ci/`).
- **The release, in order:**
  - the squash `15197e8` (pinned to `a4f96fb`), its tree equal to the branch's (`158c359`);
  - `main`'s push run passed 10 of 10
    ([43655056892](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/43655056892));
  - the tag `v0.1.2`, tag object `bb70e9f`, on `15197e8`: annotated and signed with the
    release key, a good signature by `git tag -v`, checked absent locally and on origin
    first, then pushed alone;
  - the tag's Pages run passed: build 42 s, deploy 11 s
    ([43656883727](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/43656883727));
  - the tag's CI run passed 10 of 10
    ([43656883755](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/43656883755)).
- **The site, live** (`research/v0.1.2/live-check.sh` and its log):
  - all 16 pages and the stylesheet answer 200;
  - all 16 links to repository files name `blob/v0.1.2/`, and none names another ref;
  - the live quick start clones `--branch v0.1.2`;
  - the check was watched failing first, before the deploy: 17 404s, exit 1.
- **The GitHub Release** (release 445694260, `research/v0.1.2/release/`):
  - made by ADR-0042's recipe: from the tag with `--verify-tag`, as a draft;
  - its notes are `[0.1.2]` as the tag holds it, 768 bytes, and the stored body was checked
    byte for byte, as a draft and once published;
  - published as the latest, and `releases/latest` answers `v0.1.2`;
  - its one link, to the site, answers 200.
- **GitHub's source tarball**, listed, not unpacked: 933 entries, none under `.plans/` and no
  `AGENTS.md`, where `v0.1.1`'s held 3,822 under `.plans/`. It holds the 16 docs pages and
  `site/`, its submodule directories are empty, and `Akku.manifest` names 0.1.2.
- **Learned:** creating Pages through the API made the `github-pages` environment take the
  branch `main` alone. A tag's deploy needed the `v*` rule added, as the siblings' have it.
- **No agents ran.**

### 2026-11-14 — the docs site (PR #66, `473f1f2`), after the records (PR #65, `ce14953`)

- **Asked by the maintainer, 2026-11-14:** "lets do the site PR", after ADR-0042, which says
  to follow circuit, the newest in the family.
- **Built:**
  - circuit's generator, `site/` and `build-site.sps`, with its suites and check, adapted to
    chez-curl's blob URL, names and nav;
  - `make site-deps`, `site`, `check-site` and `check-site-deps`;
  - chez-cmark-gfm as a `depends/dev`, its `Akku.lock` entry byte for byte circuit's;
  - a seventh invariant in `tests/check-site.sps`: the nav is `docs/README.md`'s "The pages";
  - `(site-testing)` and `test-site-testing`, with `check-suites` holding `tests/site-*.sps`
    to `site-exit-form`;
  - the container gaining cmark-gfm, tar and xz, and exporting `CHEZ_CMARK_GFM_LIBS`;
  - CI's `site` job, the tenth, and `pages.yml`;
  - `.gitattributes`.
- **Found on the way:** the CI site job's steps, run in a `--rm` `ubuntu:24.04` container
  with apt's Chez 9.5.8, refused the site's suites at once. They imported `(curl-testing)`,
  whose `(curl private require-threaded)` refuses any Chez below 10.4.0. ADR-0042 decision 4
  had already ruled it out. Hence `(site-testing)`, and `src/` on no site suite's path.
- **Watched failing:**
  - `test-manifest`, 3 rows, on the old manifest and lock;
  - the launcher test's 7 new checks on the old entry script;
  - the self-test's two cmark-gfm assertions, with the variable naming no file;
  - 16 plants, each in a copy of the tree (`research/adr-0042/site/plants.sh` and its log).
- **Measured** (`research/adr-0042/anchors/`, `research/adr-0042/site/`):
  - both anchor rules give GitHub's anchor for each of the 175 headings in `docs/`;
  - a directory link answers 301 to `tree/`, then 200.
- **Checked:**
  - in the container, `make test` 47 of 47, `check-site`, `check-test-fails`, `check-clean`,
    `check-site-deps`, `check-memory-gate`, `check-floors` and `check-help`;
  - from the host, `make check-guix` and `make check-pins`;
  - the CI site job's steps in Docker, every command logged;
  - the Mac: `make test` 47 of 47, and `make check-site` all green, so chez-cmark-gfm finds
    Homebrew's cmark-gfm (`research/adr-0042/site/mac/`).
- **Reviewed:** an adversarial review on Opus (read-only) found no blockers, 2 majors and 10
  minors.
  - Fixed: CI never ran `check-site-deps`; comments copied from circuit were false here; the
    site suites were listed three ways by hand; `site-check.sps` matched the suites' name;
    Pages' permissions were workflow-wide; `tar` and `xz` were missing from the self-test.
  - Recorded in ADR-0042: from v0.1.2 on, an archive holds no `.plans/`, which
    `test-collect-safe` reads, and a GitHub archive never held the submodules.
  - Left, each with a reason: `check-site` needs every submodule; a copied suite's top-level
    render dies unnamed on a failed load, though its exit is still non-zero.
- **CI:** #65 passed 9 of 9, and #66 10 of 10, its site job in 43 s (`research/v0.1.2/ci/`).
- **The merges:**
  - #65 first, squash `ce14953`, its tree equal to the branch's; `main` then passed 9 of 9
    ([43648702986](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/43648702986));
  - #66 next, squash `473f1f2`. It sits on `ce14953`, so the check was the change: the two
    diffs share a patch-id, and the squash adds #65's files alone over the tested head.
    `main` passed 10 of 10
    ([43650526872](https://github.com/Kiyomi-Computation-Systems/chez-curl/actions/runs/43650526872)).
- **Pages turned on**, at the maintainer's ask (`research/v0.1.2/pages-settings.txt`):
  - built from GitHub Actions, HTTPS enforced;
  - the `github-pages` environment took `main` alone, and the `v*` tag rule was added.
- **Agents:** one, the review: Opus, 273,422 tokens, 83 tool calls, 14 min 51 s.
- **Learned:**
  - The container cannot show what a CI lane on another toolchain refuses: run the job's
    steps in its runner's image before the PR.
  - When copying a sibling, diff its workflow steps as well as its files.
  - Read a check's header before writing a file it reads: `check-suites` warns that a quoted
    exit form trips it.

### 2026-11-14 — ADR-0042, and the Releases for `v0.1.0` and `v0.1.1`

- **Asked by the maintainer, 2026-11-14:** whether the release was cut, the site made and
  Pages set; then an ADR, after circuit's setup; then "ship them", the Releases.
- **Decided:** [ADR-0042](decisions/0042-a-docs-site-and-github-releases.md), each choice
  the recommended option. [ADR-0038](decisions/0038-m8s-scope.md) gains an amendment pointing
  to it.
- **The Releases,** each by ADR-0042's recipe, made on the host with `gh`:
  - each made from its tag with `--verify-tag`, first as a draft;
  - the title is the tag message's subject;
  - the notes are the tag's CHANGELOG entry, intro to last bullet (`extract.py`): 13,447 bytes
    for 0.1.0, 923 for 0.1.1;
  - the stored body was checked byte for byte against the notes and title (`check.py`), as a
    draft and again once published.

  `v0.1.0` (release 445573495) was published with `make_latest` false, then `v0.1.1`
  (445573877) with it true. `releases/latest` answers `v0.1.1`, and neither is a draft or a
  prerelease. Both tags are unmoved on origin: `75d5aa0`, then `b55243e`, peeling to
  `ecfdbf1` and `79c6ced`.
- **Their links:**
  - GitHub renders an entry's relative links as `blob/<tag>/`: 31 in 0.1.0's body name
    `blob/v0.1.0/`, and 2 in 0.1.1's name `blob/v0.1.1/`, beside its one link to curl.se.
  - Each of the 21 distinct URLs answers 200. That shows a page, not an anchor; `test-docs`
    held the anchors at each tag.
- **Kept:**
  - the notes, both scripts, each Release's JSON and rendered body, and the checks' log, in
    [`research/adr-0042/releases/`](research/adr-0042/releases/);
  - a secret scan of the JSON and the log, whose hits are the CHANGELOG's own prose.
- **Learned:** a Release body renders each newline as a line break, as circuit's do. A draft's
  links name `untagged-…` until it is published, so links are checked after publishing.
- **No agents ran.**

### 2026-11-13 — 0.1.1, a documentation release (PR #59, `79c6ced`), tagged `v0.1.1`

- **Asked by the maintainer, 2026-11-13:** a clean v0.1.1, so a reader who clones the tag
  gets #58's docs. `v0.1.0`, a signed tag in a public repository, stays where it is.
- **Built:** CHANGELOG.md's `[0.1.1]` entry, dated 2026-11-13, and its link references;
  `Akku.manifest` at 0.1.1; README.org and the quick start cloning `v0.1.1`, the quick start
  having cloned `main`; README.org's Status naming no version. `test-manifest` holds each `git
  clone` line of the two, one in each, to the manifest's version's tag.
- **Watched failing:** the new check on the quick start's `main` clone, on the manifest and the
  changelog bumped alone, and on a second clone line and a missing one, planted in copies.
- **Checked:** `test-manifest`, 69 of 69; `check-floors`; `test-docs`; `make test`, 46 of 46;
  `check-test-fails`. No Mac run: no code changed since `v0.1.0`.
- **CI:** at `f721243`, three attempts, the maintainer choosing a rerun after each failure; neither
  failure was the PR's, which touched no code. Attempt 1: `memory-1` failed `test-engine`'s
  second stop "at once", 52 ms against 50, Valgrind clean
  ([jobs](research/v0.1.1/ci/pr59-run-43437734134-jobs-attempt1.txt),
  [log](research/v0.1.1/ci/pr59-run-43437734134-memory-1-attempt1.log)), `memory-1` 22 min
  38 s. Attempt 2: `test-engine` passed, and `test-auth`'s first check failed, the origin's
  announcement read past 5,000 ms though its whole line came, Valgrind clean
  ([jobs](research/v0.1.1/ci/pr59-run-43437734134-jobs-attempt2.txt),
  [log](research/v0.1.1/ci/pr59-run-43437734134-memory-1-attempt2.log)). Attempt 3: all nine
  passed ([jobs](research/v0.1.1/ci/pr59-run-43437734134-jobs-attempt3.txt)), `memory-1` 17
  min 46 s.
- **The release:**
  1. The squash's tree, `faafc2f`, the same as the tested branch's.
  2. `main`'s push run for `79c6ced`, read: all nine passed
     ([jobs](research/v0.1.1/ci/main-run-43481419667-jobs.txt)), `memory-1` 17 min 41 s,
     `memory-2` 18 min 0 s.
  3. `v0.1.1` on `79c6ced`, annotated and signed by the release key, made and pushed by me as
     the maintainer asked, 2026-11-13.
  4. CI's run on the tag, read: all nine passed
     ([jobs](research/v0.1.1/ci/tag-v0.1.1-run-43484492213-jobs.txt)), `memory-1` 18 min 13 s,
     `memory-2` 13 min 34 s.
- **Learned:**
  - a release whose code is unchanged still meets the gate's timing bounds on slow runners:
    both are carried;
  - Claude Code's auto mode took "do the process" as no request to commit: each commit, push
    and pull request is asked for on its own.

### 2026-11-12 — the examples' test server, in the docs (PR #58, `c0bb0d2`)

- **Decided by the maintainer, 2026-11-12:** Node stays the test server, said plainly to run it
  alone, never a program using chez-curl. Rejected: chez-http-server, HTTP/1.x only by design,
  so it cannot cover the HTTP/2 and TLS faces 15 of the 46 suites use (ADR-0005 and ADR-0011
  stand).
- **Changed:** each example's head comment, README.org, the docs index, the quick start and each
  page with an example say to start `node tests/origin.mjs` first and to take the address after
  `"http":`; the index marks `json-api.sps`'s `make deps` and library path. README.org: Node's
  role, `openssl` and GNU `timeout` for the tests, its Status's libcurl sentence, the install
  step cloning the tag, and libcurl linked to curl.se. `origin.mjs`'s header names the examples.
- **Found by the maintainer, following the docs on the Mac:** `h2c`'s address, the last of the
  three the server prints, answers HTTP/1.1 with HTTP/2 frames, "Unsupported protocol"; and
  `json-api.sps` run with the others' `--libdirs src` finds no `(jsonparse easy)`. Both are
  named in the docs now.
- **Checked:** every example the same datums, `origin.mjs` changed in comment lines alone;
  `check-floors`, `make test` 46 of 46, `check-test-fails`; `test-docs`, `test-examples` and
  `test-reference` on the final wording. CI at `7ba4e58`, all nine passed; `main`'s push run for
  `c0bb0d2`, all nine passed.
- **Learned:** a scripted run of the docs parsed the right address for itself, and so never met
  the reader's choice among three: walk run instructions as a reader would, and try the
  plausible wrong picks.

### 2026-11-11 — M8 slice 6: the 0.1.0 release (PR #55, `2f83de9`), tagged `v0.1.0` on `ecfdbf1`

- **Decided by the maintainer, 2026-11-10,** the recommended option where one was given: the
  repository stays public; v0.1.0 is the signed tag alone, no GitHub Release and no Akku; a Linux
  arm64 lane waits past M8 (ADR-0038, amended 2026-11-10). On 2026-11-11: the comment sweep
  before the tag, and the tag on its squash.
- **Built** (the plan, §3.6): CHANGELOG.md's 0.1.0 entry, in Keep a Changelog's form, what each
  area adds and its known limitations; `Akku.manifest` at 0.1.0; `test-manifest` holding the
  manifest's version to the changelog's latest release, its reader refusing a release heading at
  another level, indented, out of order by version or date, or badly dated, and reading no
  heading inside a fence; slice 5's close-out. And, from the Mac's first run, `p256-key-text`:
  OpenSSL 4 writes a P-256 key as `Public-Key: (256 bit field, 128 bit security level)`, where
  OpenSSL 3 and LibreSSL write `(256 bit)`.
- **Watched failing:** my 7 mutants on the first reader, each caught, and 16 on the rewritten
  one, each caught but one, which is equivalent; `p256-key-text`'s 3.
- **Reviewed** (Opus, read-only): no blocker; three majors, each reproduced or read against the
  suites' rows, and fixed: a refused URL's reason moves with the version; a head can meet
  libcurl's own limit before the cap; seven changelog shapes passed the reader, a release
  appended below an older one among them. The review's 20 shapes each give the right answer now.
  Its minors are answered, among them the public date, 2026-11-08 by the commits' clock.
- **Checked:** CI's main chain in the container, three times, 46 of 46 each; `make check-pins` on
  the host; a static OpenSSL 4.0.0 in the container failing the old suites' two checks and
  passing the fixed ones ([research](research/m8/slice6/verify/openssl4/)). The Mac at `08eca49`:
  44 of 46 under OpenSSL 4.1.0
  ([log](research/m8/slice6/mac/mac-8.7.1-make-test-openssl41.log)); at `f59f7ef`, 46 of 46
  ([log](research/m8/slice6/mac/mac-8.7.1-make-test-2.log)).
- **CI:** at `96e7605`, all nine passed ([jobs](research/m8/slice6/ci/pr55-run-43003943605-jobs.txt)):
  `memory-1` 18 min 14 s, `memory-2` 17 min 33 s.
- **The release, as §3.6 lists it:**
  1. `main`'s push run for `2f83de9`, read: all nine passed
     ([jobs](research/m8/slice6/ci/main-run-43007331172-jobs.txt)), `memory-1` 15 min 45 s,
     `memory-2` 20 min 48 s.
  2. The squash's tree, `124030b`, the same as the tested branch's.
  3. Then, by the maintainer's choice, the comment sweep, merged as PR #56 (`ecfdbf1`), its tree
     the same as its branch's; its close-out is below.
  4. `v0.1.0` on `ecfdbf1`, annotated and signed by the release key, made and pushed by me when
     the maintainer asked, 2026-11-11.
  5. CI's run on the tag, read: all nine passed
     ([jobs](research/m8/slice6/ci/tag-v0.1.0-run-43140488154-jobs.txt)), `memory-1` 17 min 51 s,
     `memory-2` 20 min 12 s.

  CHANGELOG.md's entry keeps 2026-11-10, the day it was written.
- **Subagents,** each Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | changelog writer | 191k | 7 min |
  | adversarial review | 297k | 16 min |
- **Learned:**
  - my first reader passed seven shapes the review planted: I had mutated my own rules, not
    inputs I had not imagined;
  - a summary inherits its sources' overreach: the changelog took "alike on every libcurl" from
    `docs/errors.md`, and the suites' by-version rows caught it;
  - the Mac's tools move under it: Homebrew moved `openssl` from 3.6.3 to 4.1.0 between two
    slices' runs, and a static build in the container reproduced the failure in two runs;
  - a record takes the commits' local date, never CI's UTC day.

### 2026-11-11 — comments for developers, before the tag (PR #56, `ecfdbf1`)

- **Asked by the maintainer, 2026-11-11:** every comment in `src/` and `tests/` for a developer
  reading the code, not a way post for whoever built it. **Decided,** each the recommended
  option: a bare ADR number stays, as a pointer to why, its amendment dates and decision numbers
  gone; comments alone, so test names, printed messages and the tables' `where` strings keep
  their wording; no Mac run, since no code changed.
- **Changed:** 109 files, comments alone. Gone: milestones, slices and plan sections; reviews and
  audits as provenance; paths into `research/` and `build/`; pointers to `traps.md` and
  AGENTS.md; dates of the work, the maintainer, and the Mac as a machine. History reads in the
  present tense. Fixed on the way: `check-seam.sps` named two of the five callables
  `transfer.sls` locks.
- **Checked:** every edited Scheme file reads as the same datums as its `main` copy, so no code,
  string or test name changed; the shell, JS and `.supp` files changed in comment lines alone;
  the C files compile to the same code. Each check failed on planted edits first. In the
  container: `make test`, 46 of 46, before the review's fixes and after; `check-test-fails`,
  `check-variadic`, `check-dev`, `check-clean`, and `check-memory-gate`'s 45 cases.
- **Reviewed** (Opus, read-only): the `check-seam.sps` comment, false before the sweep; one
  research case id left; 23 minors, dangling referents and history in the past tense. All fixed.
- **CI:** at `298e2c0`, all nine passed ([jobs](research/m8/slice6/ci/pr56-run-43032415214-jobs.txt)):
  `memory-1` 18 min 6 s, `memory-2` 13 min 36 s. `main`'s push run for `ecfdbf1` failed all nine
  at apt, before any build: the runners could not resolve `azure.archive.ubuntu.com`. The
  maintainer chose a rerun, which passed all nine
  ([jobs](research/m8/slice6/ci/main-run-43036302250-jobs.txt)): `memory-1` 21 min 21 s,
  `memory-2` 17 min 4 s.
- **Subagents:** seven on disjoint file groups, each Sonnet, and a review on Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | `transfer.sls` | 318k | 13 min |
  | engine, conditions, native, constants | 275k | 11 min |
  | the rest of `src/` | 282k | 12 min |
  | 5 suites | 206k | 9 min |
  | 9 suites | 336k | 18 min |
  | 15 suites and scripts | 252k | 15 min |
  | 68 smaller files | 261k | 18 min |
  | adversarial review (Opus) | 391k | 12 min |
- **Learned:**
  - a reader that skips comments proves a comment-only change: the Scheme reader's datums, before
    and after;
  - agents briefed with a search pattern find what it names: spike E1, a mutation log and "watched
    failing on a mutant" stayed until my scan of every comment line;
  - parallel agents share the session's scratchpad, and two overwrote each other's helper
    scripts: a brief names each agent's own scratch directory.

### 2026-11-08 — M8 slice 5: headers and a JSON API, with jsonparse (PR #54, `d6ca0ba`)

- **Decided by the maintainer, 2026-11-08,** each the recommended option: a slice before the
  release; jsonparse as one pinned submodule, byte-machine nested in it, a dependency of one
  example alone; one page, Headers and JSON (ADR-0041).
- **Built** (the plan, §3.10): `docs/headers-and-json.md`; `examples/json-api.sps` and its
  expected output; jsonparse at `2e3ae12b`, byte-machine v0.8.0 inside it; `make deps` linking
  both, refusing with the host's command when either is missing; `make check-pins` holding each
  checkout to its gitlink; the origin's `/json` route, held rule by rule by `test-origin` with
  whole answers; `test-examples` letting `json-api` alone import `(jsonparse easy)`, and running
  each example with the library path its own run line names; `test-docs` holding every run line a
  page writes, and every reason a Reason table names; `check-clean` checking jsonparse's links.
- **Watched failing:** my mutants on `check-pins` (three), the import and run-line rules (two),
  `check-clean` (one) and `test-docs`' new checks (three); the builder's 26 on the route, 2 on
  the example and 1 on the page.
- **Reviewed** (Opus, read-only): no blocker; one major, 8 of its 9 route mutants passing
  `test-origin`, of which I reproduced three: all 9 are caught now. Six page claims wrong or
  partial, each read against the code and fixed, among them a session's `Content-Type` winning
  over a form's, and a 303 dropping a JSON body's headers. The records corrected: jsonparse is
  tested upstream on Chez 10.4.1, here on 10.4.0.
- **Accepted:** the example's media-type helper takes `application/json; charset=utf-8`, a rule
  no test holds, since the route sends the bare type.
- **Checked:** CI's main chain in the container, 46 of 46, `check-test-fails`, `check-variadic`,
  `check-dev`, `check-clean`, `check-memory-gate`, three suites under the gate; the two changed
  suites on the four Docker libcurls under Node 20.10.0 and 22.23.4; a probe of what each call
  sends, the page's claims holding on all five Linux libcurls. The Mac at `8779295`: 44 of 46 in a
  run the laptop slept through ([log](research/m8/slice5/mac/mac-8.7.1-make-test-slept.log)),
  then 46 of 46 under `caffeinate -i` ([log](research/m8/slice5/mac/mac-8.7.1-make-test-2.log)).
- **CI:** at `fb5b156`, all nine passed ([jobs](research/m8/slice5/ci/pr54-run-42543146811-jobs.txt)):
  `memory-1` 18 min 16 s, `memory-2` 21 min 4 s. `main`'s push run for `d6ca0ba` (42545976587)
  first failed all nine in 3 s on the account's billing; the maintainer made the repository public
  on 2026-11-08, and its rerun passed all nine
  ([jobs](research/m8/slice5/ci/main-run-42545976587-jobs.txt)): `memory-1` 21 min 20 s,
  `memory-2` 21 min 42 s.
- **Subagents,** each Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | builder | 325k | 33 min |
  | adversarial review | 315k | 23 min |
  | fix round, the builder resumed | 424k, the resume's line | 20 min |
- **Learned:**
  - an isolated worktree has neither the uncommitted changes nor the submodules: the builder's
    first launch went there, and was stopped at once;
  - a test origin's route is held by its mutants, not its tests' count: 8 of 9 passed the
    builder's own;
  - a laptop that sleeps fails socket deadlines: the Mac runs under `caffeinate -i`.

### 2026-11-08 — M8 slice 4: the user docs (PR #53, `9d2f573`)

- **Measured first** ([`research/m8/slice4/`](research/m8/slice4/)): the docs survey's tables
  again, on the merged surface. 194 exports, each with a signature comment, 3 of which disagreed
  with their code and 12 in part; the records' 45 promises that a thing is documented, and M8's 23
  more, of which README.org kept 24 and none; 312 of README.org's claims read against the code, one
  wrong; 104 per-version rows a caller can meet.
- **Decided,** each the measurement's recommended option, the plan's design or the records': an
  example's native counts come from a wrapper, so an example imports public libraries alone; a
  record's "documented in README.org" is kept by the docs (ADR-0038, amended 2026-11-08); the
  plan's §3.5 and §3.8 corrected.
- **Built** (the plan, §3.5), by two builders on disjoint files from one brief: README.org, cut to
  about 100 lines; 14 pages and `docs/reference.md`, an entry for each export; ten examples and
  their expected output; `tests/test-examples.sps`, 45 tests, each example run twice against one
  origin through `tests/example-runner.sps`, with a leaking control; `tests/test-reference.sps`,
  21 tests, the entries held to `library-exports` and each key table to the code's lists;
  `tests/test-docs.sps`, 42 tests, every block's language, example and output blocks as runs of
  their files, names, links and anchors, the index, history words; six signature comments.
- **Watched failing:** four mutants of mine, two of which survived the build: a runner that printed
  its counts too early, and a Scheme block without its info string. Both are caught now.
- **Reviewed** (Opus, read-only): no blocker; seven majors, each reproduced and fixed, among them a
  failure's class moving with the libcurl, a file part read again on each retry, an example that
  printed differently when run again against one origin, and 13 planted faults that passed the
  suites. The suites now fail on 9 of them; a wrong type, a wrong "Raises", a wrong page and a
  fragment's wrong answer only a reading of the code catches. Thirteen minors, answered.
- **Checked:** CI's main chain in the container, 46 of 46, `check-test-fails`, `check-variadic` and
  `check-memory-gate`, the three suites under the gate; the examples on the Docker lanes under Node
  20.10.0 and 22.23.4; the Mac's `make test` at `ad0cfb0`, 46 of 46
  ([log](research/m8/slice4/mac/mac-8.7.1-make-test.log)).
- **CI:** at `ff8bf31`, all nine passed ([jobs](research/m8/slice4/ci/pr53-run-42514375367-jobs.txt)):
  `memory-1` 18 min 1 s, `memory-2` 17 min 37 s. `main`'s push run for `9d2f573` (42516364435)
  passed all nine ([jobs](research/m8/slice4/ci/main-run-42516364435-jobs.txt)): `memory-1`
  21 min 16 s, `memory-2` 21 min 29 s.
- **Subagents,** each Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measure | 638k, and 2.1M across five agents it launched unasked | 33 min |
  | builder A, the pages and examples | 515k | 37 min |
  | builder B, the reference and checks | 493k | 41 min |
  | adversarial review | 482k | 27 min |
  | fix round, A and B | 614k and 631k | 14 and 38 min |
- **Learned:**
  - a structural check of docs passes wrong prose: the review's reading against the code found the
    majors, and plants that asked what wrong docs pass found 13 holes my mutants did not;
  - a flaw in a shared brief reaches every builder: it left output blocks unchecked;
  - run a test as a reader runs it: one run per fresh origin hid an example's rerun;
  - every brief says "launch no agents of your own".

### 2026-11-08 — M8 slice 3: multipart bodies of fields and files (PR #52, `fb62a0b`)

- **Measured first** ([`research/m8/slice3/`](research/m8/slice3/)), through a prototype in the
  engine on the five Linux lanes and the two builds without mime, two runs each: the load's probe;
  each part kind and method over three faces; the default types; hostile bytes; a caller's
  `Content-Type`; the file check and what follows it; resends; the header cap beside `MIMEPOST`.
  Through the engine it found what the plan's C probe hid: a file grown after the check is sent
  past `Content-Length` on 7.85.0 and 8.5.0, which the probe's stand-in had logged as garbage.
- **Decided by the maintainer,** each the recommended option (ADR-0039 and ADR-0023, amended
  2026-11-07): `curl-request-body` answers a copy, and submit refuses a relative path; a grown
  file, and a pseudo-file whose size is not its content, are documented by version; and
  `curl-request-with` takes a `url` key, through which the high level builds each hop, so its
  core makes no file-system call.
- **Built** (the plan, §3.1 and §3.4): the `multipart` body and its rules; ten bindings,
  `curl_formadd` the seventh variadic use; the load's probe, its answer kept as data; the `mime`
  kind, freed after `curl_easy_cleanup`; `MIMEPOST` a body field's, set last, `MIME_OPTIONS`
  owned; no `Content-Type:` blank beside it; the engine's file check outside every critical
  section; the high level's `multipart` key through redirects, retries and groups;
  `tests/test-multipart.sps`, 73 tests and a table of 16 cells by six libcurls; the origin's
  `/parts` route; `tests/mime-abandon.sps`.
- **Watched failing:** 42 mutants of the builder's, and 6 of mine, of which one survived until
  the fix round: the engine's open, skipped, which no test reached.
- **Reviewed** (Opus, read-only): no blocker; three majors, each reproduced: a timer's raise in
  the engine's check read as `part-file` through a guard; `curl-mime-add-part!`'s step answers
  went untested; procfs and sysfs files pass the regular-file rule. Fixed, the third documented
  by the maintainer's choice; seven minors, answered in the same round.
- **The Mac ran it,** 2026-11-07: `make check-variadic` at `424cb5b`, all 37 steps on
  `tarm64osx`, the `curl_formadd` use watched failing; `make test` 42 of 43, `test-multipart`
  run twice to fill its 8.7.1 row, and failing one test of its own on the `/private/var` link;
  fixed, it passed at `b74407a`, 73 of 73 ([logs](research/m8/slice3/mac/)).
- **CI:** the first run, at `928ac85`, failed `main`, `gnutls` and `memory-1` on one cell, 8.5.0's
  grown file over HTTP/2: those jobs run the runner's Node 22.23.4, which answers the overrun 56
  where Node 20 answers 92. Reproduced in Docker, 6 of 6, and the cell holds both
  ([research](research/m8/slice3/ci/)). At `a8d5236`, all nine passed
  ([jobs](research/m8/slice3/ci/pr52-run-42443419929-jobs.txt)): `memory-1` 20 min 59 s,
  `memory-2` 19 min 51 s. `main`'s push run for `fb62a0b` (42483336626) passed all nine
  ([jobs](research/m8/slice3/ci/main-run-42483336626-jobs.txt)): `memory-1` 20 min 47 s,
  `memory-2` 13 min 19 s.
- **Subagents,** each Opus:

  | Agent | Tokens | Calls | Time |
  |---|---|---|---|
  | measure | 835k | 246 | 90 min |
  | build (the same agent) | 753k | 337 | 130 min |
  | adversarial review | 395k | 93 | 25 min |
  | fix round, part 1 | 894k | 55 | 20 min |
  | fix round, part 2 | 968k | 50 | 53 min |
- **Traps recorded** (`traps.md`, AGENTS.md): a stand-in that answers at `Content-Length`; a child
  inheriting a FIFO's fd; Valgrind's suppressed total counting `default.supp`'s blocks; macOS's
  `/var` link; Node's HTTP/2 answer to DATA past a stream's length, by Node's version.
- **Learned:**
  - a cell that measures the test origin's answer measures Node too: run it under CI's Node
    before the pull request;
  - a mutant that asks why a check exists finds what a list of mutants does not: the engine's
    open went untested past 31;
  - a brief that says "read the traps" does not stop one: name the trap in the work item;
  - read the seam's rules before naming a mechanism that must cross them.

### 2026-11-07 — M8 slice 2: the header cap (PR #51, `bd54721`)

- **Measured first** ([`research/m8/slice2/`](research/m8/slice2/)), through a prototype in the
  engine on the five Linux lanes, two runs each: the edges, buffered and streamed, over HTTP/1.1
  and HTTP/2; every head kind counted across the transfer; nghttp2's limit on a head comes first
  only on 7.85.0 and 8.5.0; 8.5.0's lost HTTP/2 trailer refusal; and `SUPPRESS_CONNECT_HEADERS`
  hiding a `CONNECT` answer from the callable on every lane. The callable costs about 0.4 to
  1.3 µs a line natively, and 21 to 25 ms a 1,000-line response under the gate.
- **Decided by the maintainer,** each the recommended option (ADR-0040, amended, decisions 5 and
  6): `SUPPRESS_CONNECT_HEADERS` owned; `HTTP_TRANSFER_DECODING` the hatch's. Mine: the origin's
  HTTP/2 faces raise `maxSendHeaderBlockLength` alone.
- **Built** (the plan, §3.3): the header callable on every transfer; 1,000 lines and 102,400
  bytes a transfer; `header-limit`, of `&curl-too-large`, the recorded reason winning over
  libcurl's code, 0 among them; a status line `HTTP/`, a digit, an optional `.` and digit, then a
  space, at a head's start alone; a mark seam holding the refusal of every later call;
  `tests/test-headers.sps`, 43 tests and a table of 12 cases by five libcurls; the origin's head
  routes, `/raw/head417` keyed and `/proxy-arm`; test-transfer's two cases as cap tests.
- **Watched failing:** 22 mutants of the builder's and 4 of mine.
- **Reviewed** (Opus, read-only): no blocker; one major, reproduced: no test held that a status
  line is exempt only at a head's start. Fixed with the strict pattern and lines named
  `HTTP/1.1 x-NNNNNN`; six minors fixed too. **One hole left, recorded:** a trailer section's
  first line that matches the pattern counts one line under, once a section.
- **The Mac ran `make test`,** 2026-11-07, at `dd6888c`: 42 of 42, `test-headers`' 8.7.1 row
  matching in every cell ([log](research/m8/slice2/mac/mac-8.7.1-make-test.log)).
- **CI:** at `71974bc`, all nine jobs passed
  ([jobs](research/m8/slice2/ci/pr51-run-42371025005-jobs.txt), memory logs beside it): `memory-1`
  took 19 min 6 s and `memory-2` 19 min 2 s, `test-headers` 40.2 s under the gate, in shard 2.
  `main`'s push run for `bd54721` (42375048679) passed all nine
  ([jobs](research/m8/slice2/ci/main-run-42375048679-jobs.txt)): `memory-1` 17 min 8 s, `memory-2`
  19 min 24 s.
- **Subagents,** each Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measure | 541k | 94 min |
  | build | 905k | 150 min |
  | the 417 trap, reproduced | — | 7.5 min |
  | adversarial review | 333k | 19 min |
  | fix round | 152k | 56 min |
- **Traps recorded** (`traps.md`, AGENTS.md): Node's HTTP/2 send limit, dropping a trailer block
  on Node 24 and resetting it on Node 20; 8.20.0's 417 resend on a new connection under the gate.
- **Learned:**
  - a classifier needs test inputs built to look like the class it skips, not only plain ones:
    nothing generated a header line that looked like a status line, so the exemption's place went
    untested;
  - a claim in an agent's report is a claim until a kept log shows it: the 417 trap's mechanism,
    and "every process", held only once reproduced, and the second as 1 of 2.

### 2026-11-06 — M8 slice 1: the memory job in two (PR #50, `9fdb9f3`)

- **Measured first** ([`research/m8/slice1/`](research/m8/slice1/)): each suite's time under the
  gate, from the memory logs of four CI runs of the same suites. The runner's speed varied 1.55
  times between them; test-transfer and test-unsupported moved most.
- **Built** (the plan, §3.2): `MEMORY_SUITES_1` (21 suites) and `MEMORY_SUITES_2` (20), written
  out and balanced by those times; `make test-memory MEMORY_SHARD=1` and `=2`, with no shard every
  suite as before; refusals of any other shard, of one beside a `MEMORY_SUITES` from outside, and
  of a shard's list, `MEMORY_RUN` or `MEMORY_RUN_NAME` set from outside. CI's `memory-1` and
  `memory-2` each run the planted defects first. `check-memory-gate` gains six cases: every suite
  once between the shards, read from what `test-memory` ran, each suite's command to Valgrind held
  to case e's; the refusals; and `ci.yml`'s two jobs, after the planted defects, with no `if:` or
  `continue-on-error:`.
- **Watched failing:** 18 mutations, each in a copy of the tree, each failing in one case alone,
  naming its defect. The check's first run found a quote in `MEMORY_SHARD` breaking the recipe's
  shell before its refusal ran.
- **Reviewed** (Opus, read-only): no blocker or major. Its first minor, reproduced: Valgrind's
  flags weakened on the shard path alone passed every case, since no plant runs through a shard;
  hence each suite's command held. Its second: a shard's list could be set from outside.
- **CI:** at `20cd0d3`, all nine jobs passed. `memory-1` took 18 min 47 s, its 21 suites 967 s;
  `memory-2` 18 min 34 s, its 20 suites 954 s; the planted defects 135 s each, 39 cases. The run
  took 18 min 47 s, where the four before it took 23 to 35 minutes; as one job, these suites would
  have taken 32 minutes on that runner. `main`'s push run for `9fdb9f3` (42305322110) passed all
  nine: `memory-1` took 13 min 22 s, its suites 688 s, and `memory-2` 20 min 3 s, its suites 962 s
  and its setup 102 s. Each job takes a runner of its own, and those two differed.
- **Not needed:** `main` has no branch protection and no rulesets, so no required check named the
  old job; the plan named the setting and did not read it until the maintainer asked.
- **Subagents:** one, Opus: the adversarial review, 195k tokens, 15 min.
- **Learned:**
  - the planted defects proved the gate on one path, and CI takes another: a check of a path
    holds what travels it, not what a neighbouring path showed;
  - a fact a read-only call settles is read before it is raised as a question.

### 2026-11-06 — the items carried past M7 (PR #47, `fbc6fce`)

- **Scope, by the maintainer:** the fixes and the 8.5.0 note, and a probe for the Mac; the
  header cap waits for M8's plan, and slice 1's floor flake for a branch of its own.
- **Measured first** by two Opus agents in parallel, on disjoint files and CPUs
  ([`research/m7/carried/`](research/m7/carried/)):
  - **the races:** test-origin-tls's `/refuse` race was the origin's: over TLS, Node lost an
    `RST_STREAM` queued behind the SETTINGS ACK when the client's close_notify came with the
    request (5 of 21 gate runs on `main`). The stall PR #45 found in test-group reached
    test-http-client's and test-mailbox's SIGINT children; test-engine's holds nothing;
  - **the guard:** `call-state`'s guard compounded a caller's Ctrl-C or timer handler's raise,
    turned a continuable one into `&non-continuable`, and, declining a non-condition, rewound
    into the URL parse's critical wind, whose re-entry refusal came out instead; an engine
    swept a tick at a time landed inside the checks 3,023 times, 881 resumed calls refused.
    8.5.0's paused HTTP/2 send proved a race, 9 of 4,760 runs, not a rule.
- **Decided by the maintainer,** each the recommended option (ADR-0025, amended 2026-11-05 and
  after its review, 2026-11-06): one critical section around a call's checks, the guard inside
  taking every raise as data; README.org's 8.5.0 bullet; then, after the review, every guard
  around a critical wind audited and fixed, and a URL past libcurl's 8,000,000-byte cap refused
  as the checks begin.
- **Built:** the origin's HTTP/2 faces half-open, with a test that stops the origin across a
  request; `child-hold` in the two suites' children; `call-state`'s section, a single call's
  redirect step and `curl-submit`'s two URL parses each in a section of their own, with private
  seams; the URL cap in `checked-input`; the holds documented as rates in `(http-client)`'s
  header; `tests/test-call-checks.sps`, 49 tests.
- **Reviewed** (Opus, read-only; [`review/`](research/m7/carried/review/)): no blocker; two
  majors, each reproduced: the same trap at the redirect step (1,498 of 8,000 swept calls) and
  in `curl-submit`, and the checks' hold growing with the input, 0.86 s for a 64 M-char URL; and
  eight minors. After the fix round its probes gave no re-entry refusal, and a long URL's
  Ctrl-C waited 0.03 ms.
- **Mutants I watched fail,** across the rounds: the guard outside the section; the section late;
  the refusal raised inside it; no compounding; the step and the submit before their fixes; the
  cap off by one; `main`'s origin under the new `/refuse` test; planted collections in both
  suites' children; the hatch letting CR through. A bare 1 KiB trip passed, never firing: a
  trap.
- **Checks:** `make test` 41 of 41 in the container, on each round and both agents' work
  together; the builder's four Docker lanes and 25 gate rounds; my reruns of each agent's key
  claims ([`verify/`](research/m7/carried/verify/)).
- **The Mac ran it, 2026-11-06,** at `84e7e22`: `make test` 41 of 41
  ([log](research/m7/carried/mac/mac-8.7.1-make-test.log)). Its probe settled the backend
  item: with `CURL_SSL_BACKEND` unset the init puts LibreSSL in use, as ADR-0024 records; the
  suites' SecureTransport is the Makefile's export. The item came from a trap's old line, read
  before the init, now corrected ([log](research/m7/carried/mac/mac-8.7.1-backend.log)).
- **CI:** at `473b1b4`, seven jobs passed and the memory job failed in test-unsupported's
  list's-string flip test, only refusals seen. I called it the branch's; measured, it was not:
  6 runs of 20 on `main`'s tree, 5 of 20 on the branch's. **Decided by the maintainer:** fixed
  here, its loop sleeping 1 ms after a refusal, 0 of 20. At `da485cd` all eight passed.
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | the races | 643k | 205 min |
  | the guard, measured | 535k | 67 min |
  | the guard, built, resumed | 646k | 42 min |
  | the guard, fix round, resumed | 212k | 232 min |
  | adversarial review | 422k | 37 min |
- **Traps recorded** (`traps.md`, AGENTS.md): a declining guard's rewind into a critical wind; a
  large copy's hold; Node's lost `RST_STREAM`; a planted collection's trip; a group's next hop
  started before its cancel; the stall trap and the pacing trap widened; the 8.5.0 trap amended
  to a race; the Mac backend trap corrected.
- **Carried:** in **Now**, under M7.
- **Learned:**
  - a brief for a trap asks where else its mechanism lives, not only where it showed: mine
    named `call-state` alone, and the review found two more sites;
  - a fix that changes a test's pattern is checked against every twin of that pattern before
    the PR: test-transfer's flip loops got the pause, test-unsupported's did not, and CI found
    it;
  - a failure's cause stays unknown until a control on `main` has run: I named the branch for
    CI's flip failure, and `main` failed as often.

### 2026-11-05 — M7 slice 4: the cookie jar (PR #45, `088eddd`)

- **Measured first** (the plan, §6.3; [`research/m7/slice4/`](research/m7/slice4/)), by an Opus
  agent, through a prototype of the jar in the engine, on the five Linux lanes, two runs each,
  then under the memory gate's Valgrind on Ubuntu's 8.5.0. Among its answers:
  - a loaded cookie whose name and value pass the `Cookie` line's 8,190-byte cap left every
    request to its host with an unterminated head, hanging to its timeout, on every version:
    libcurl caps a server's cookie at 4,096 bytes, a `COOKIELIST` line not at all. On 7.85.0 a
    long URL does it to a server's 4 KB cookie. I reproduced both in plain C on all five
    ([`verify/cap.c`](research/m7/slice4/verify/cap.c), `cap-url.c`), and drafted a curl bug
    report for the maintainer to file;
  - lines a read-out writes that a load cannot take back, and a load's n² cost: 10,000 lines
    took 0.24 to 0.50 s, 50,000 up to 27 s.

  I reran its Guix lane whole, which matched but for the two racing cases, and a change I planted
  in a copy was flagged ([`verify/`](research/m7/slice4/verify/)).
- **Decided by the maintainer, 2026-11-04,** each the recommended option (ADR-0035, amended,
  decisions 7 to 9): a load takes a line only in the form a read-out writes it, its name and
  value at most 4,096 bytes; lines are Latin-1 strings; a load's n² cost is documented. After the
  review, decisions 10 to 13: a `__Secure-` or `__Host-` name in any ASCII case keeps its
  prefix's rule; the jar's procedures wait with no bound, as `curl-engine-stop` does; no `;` in a
  name or value, no `=` in a name; `CONNECT_TO` stays the hatch's, documented.
- **Built** (the plan, §6.4) by an Opus builder: the jar, one `curl_share` of cookies on the
  engine's thread, its states pending, live, closing and closed, each transfer holding it; the
  natives (`curl_share_init`, `curl_share_cleanup`, `curl_share_setopt` as a variadic binding,
  the `COOKIELIST` walk, a `share` counter); the cookie-line rule, whose refusal names a line's
  index, never its text; the owned options `SHARE`, `COOKIE`, `COOKIELIST`, `COOKIESESSION`,
  `COOKIEFILE` and `COOKIEJAR`; a session's jar; README.org's "Keeping cookies"; test-cookies,
  70 tests, and `tests/jar-abandon.sps`; the origin's `/cookies`, `/cookie-log` and its open-head
  tracker. `curl-response`, `curl-head` and `http-response` became opaque.
- **Reviewed** (Opus, read-only; [`review/`](research/m7/slice4/review/)), no blocker, each
  finding reproduced before its fix:
  - **a major:** a server's `__secure-a`, read out of a jar, did not load back on 7.85.0 and
    8.20.0, which match a loaded cookie's prefix in any case and a server's in its own case alone
    (decision 10); I reproduced it on 8.20.0;
  - **a major:** the jar's wait with no bound was undecided. It was my change to the plan, made in
    the builder's brief without asking (decision 11);
  - **minors:** a `;` or an `=` let a line inject a pair (decision 12); 7.85.0 left a head open
    from a long user agent or credentials too; `CONNECT_TO` (decision 13); two mutants that
    survived, a batch left unanswered and a hold let go twice.

  The builder, resumed, fixed each.
- **Mutants I watched fail,** across the rounds: the jar's handle never attached; the expiry
  limit made strict; a refusal at the size limit; the leading dot read beside the prefix; the
  `__Host-` path rule and the `__Secure-` secure rule each moved; a failed batch left
  unanswered; a hold let go twice; `char-numeric?` for the expiry's digits.
- **Checks:** at each round, `make test` 40 of 40 in the container; by the builder, the four
  Docker lanes, test-cookies under the memory gate, and a leak probe, which I reran.
- **The Mac ran it, 2026-11-04:** at `47481b2`, `make test` 38 of 40
  ([log](research/m7/slice4/results/mac-8.7.1-make-test.log)): test-cookies printed five 8.7.1
  rows, alike in two runs, now added, and test-version's prior knowledge to an HTTP/1.1 server
  gave 56 where 8.7.1's row held 16. curl's own tool gave 56 in 6 of 200 runs against main's
  origin and 7 of 200 against the slice's, so the race is older than the slice; the row holds 16
  or 56 (ADR-0034, amended). `make check-variadic`: 33 of 33 ok, the share's arm64 step failing
  its planted binding by name. Then test-cookies 70 of 70 and test-version 27 of 27
  ([log](research/m7/slice4/results/mac-8.7.1-test-cookies-version.log)).
- **CI:** at `dde5146`, six of eight passed. GnuTLS failed once, test-auth's origin giving no
  announcement in 5 s, which I could not reproduce, and passed on a rerun. The memory job failed
  all three attempts, in two older suites' races, never seen on CI before: M5's test-group
  raise-child, and M6's test-upload `h2-answer` cell. The maintainer chose to fix both on the PR,
  measured first by an Opus agent ([`races/`](research/m7/slice4/races/)):
  - **test-group:** a collection requested inside the child's hold stalls the main thread, so the
    Ctrl-C handler ran in go's request building, where call-state's guard compounds it. My
    hypothesis, a SIGINT handed to the holder thread, was wrong. The child now calls
    `collect-rendezvous` before the hold, holds until the submit is sent, and asserts
    `(collections)` did not move across it;
  - **test-upload:** the origin's answer came before libcurl's ask for the body, 9 of 40 on both
    trees, and 8.5.0 reads nothing from an HTTP/2 transfer paused for sending. The origin's
    `/answer` now takes `hold=KEY`, released after the ask and the body's empty end: 240 of 240
    bits held.

  Each fixed test fails under a mutant: test-group's children under M5 slice 4's mutants of the
  rules they guard, `h2-answer` under a body-asked bit read from the bytes handed, and under an
  origin that never answers a held `/answer`. At `f6d32f8` all
  eight passed; so did `main`'s push run at `088eddd`. A control showed test-origin-tls's
  `/refuse?at=` race older than the slice: under the gate at two pinned CPUs it failed 2 of 3 on
  the unfixed tree and 1 of 3 on `main`. `main`'s push run at `a075629` had failed it, and I had
  not read that run.
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measurements | 868k | 89 min |
  | builder | 359k | 139 min |
  | adversarial review | 443k | 27 min |
  | builder, fix round, resumed | 491k | 61 min |
  | the CI races | 745k | 108 min |
- **Traps recorded** (`traps.md`, AGENTS.md): the cookie cap; Node's open head; `display-condition`
  on a condition without a message; a deleted cookie listed until the next add; the prefix's
  case; a failed engine's jar still live; `char-numeric?`; a racing row read many times; the
  collection stall inside a hold; 8.5.0's paused HTTP/2 send; the answer racing the ask over
  HTTP/2.
- **Carried:** in **Now**, under M7.
- **Learned:**
  - a change of my own to the plan goes to the maintainer before it goes into a brief: the wait
    with no bound reached the review undecided;
  - read `main`'s push run after every merge: `a075629`'s floor failure was evidence PR #45's
    CI lacked, and I called the first memory failure a flake too early;
  - a race's cause is measured before its fix: my SIGINT hypothesis was wrong, and a fix built
    on it would have left the stall.

### 2026-11-03 — M7 slice 3: a proxy given by URL (PR #44, `a075629`)

- **Measured first** (the plan, §6.1; [`research/m7/slice3/`](research/m7/slice3/)), by an Opus
  agent, through the engine on a prototype, on the five Linux lanes, two runs each, then under
  the memory gate's Valgrind on Ubuntu's 8.5.0. Among its answers:
  - a proxy userinfo byte that decodes to 0x00 to 0x1F sent 7.85.0 and 8.5.0 straight to the
    origin, with 200, the proxy getting nothing;
  - 7.85.0 handed one user's pooled tunnel to another user's request: CVE-2026-3784, fixed in
    8.19.0, and in Ubuntu's 8.5.0 from `8.5.0-2ubuntu10.8`, so a version alone cannot say;
  - a refused `CONNECT`'s retry split by version; 7.85.0 stalled on TLS inside TLS 7 of 50.

  I reran its Guix lane whole, which matched, a change I planted in a copy was flagged, and
  7.85.0 and 8.5.0 rerun in Docker matched ([`verify/`](research/m7/slice3/verify/)).
- **Decided by the maintainer, 2026-11-03,** each the recommended option (ADR-0037, amended,
  decisions 8 to 11; ADR-0026, amended): below 8.19.0 no tunnel is shared; a refused `CONNECT`
  is judged by its status; 7.85.0 refuses TLS inside TLS unless asked for `http/1.1`; and, after
  the review, an engine below 8.19.0 stops multiplexing at its first transfer through a proxy URL
  with userinfo.
- **Built** (the plan, §6.2) by an Opus builder: the proxy URL at both levels, its checks and
  defaults, `proxy-settings`, `proxy-ca-file` and `proxy-verify`, the six reasons, the owned
  options, `curl-transfer-error-connect-code`; the origin's proxy faces and `/proxy-log`;
  test-proxy, and its children `proxy-env.sps` and `proxy-env-join.sps`.
- **Reviewed** (Opus, read-only), each finding reproduced before its fix
  ([`review/`](research/m7/slice3/review/)):
  - **a blocker:** an environment proxy's transfer joined a live HTTP/2 tunnel opened with
    another user's credentials on 7.85.0. My brief's options for decision 8 had left it out,
    though I had half-seen it. An engine that does not multiplex closed it, measured before it
    was put to the maintainer, who chose decision 11;
  - **a major:** an `unknown-key` refusal printed a proxy URL put where a key belongs, its
    password with it. The fix round's audit then found two older leaks, and the maintainer chose
    to fix both in this slice: every public accessor now checks its argument, a URL refusal names
    its field, and `tests/test-printed.sps` holds all 186 exports to a row (ADR-0036 and
    ADR-0008, amended).
- **Mutants I watched fail,** across the rounds: `NOPROXY` dropped; the password unscanned; the
  `CONNECT` status ignored; a scheme refusal holding the URL; the switch recorded but not told to
  libcurl; two accessors put back raw; the features word read before the init.
- **Checks:** at `043ef4e`, `make test` 39 of 39 in the container, and test-proxy and the
  loading suites on the four Docker lanes and under the memory gate on 8.5.0; at `68fa464`,
  test-proxy in the container and on the four Docker lanes.
- **The Mac ran it, 2026-11-03:** at `5a98ffe`, test-proxy failed 29 of 96, every `https://`
  proxy refused: a MultiSSL libcurl's features word read before `curl_global_init` holds none of
  a backend's bits ([log](research/m7/slice3/results/mac-8.7.1-make-test.log)). I fixed it: the
  word is read from the call after the init that reads the backend, and the decoy's MultiSSL
  build sets the bit at its init, so Linux sees it. At `043ef4e`, 7 of 96, a missing
  SecureTransport row and a size of 0 where 8.7.x gives `#f`
  ([log](research/m7/slice3/results/mac-8.7.1-make-test-2.log)), both fixed at `68fa464`.
- **CI:** at `68fa464`, all eight jobs passed, the first run.
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measurements | 698k | 67 min |
  | builder | 158k | 129 min |
  | builder, fix round 1, resumed | 516k | 76 min |
  | builder, fix round 2, resumed | 607k | 41 min |
  | adversarial review | 404k | 27 min |
- **Carried:** with `CURL_SSL_BACKEND` unset, the Mac selects SecureTransport at the init, where
  ADR-0024 records LibreSSL; slice 1's floor flake did not recur.
- **Learned:**
  - a gap seen while drafting a decision's options goes into the options;
  - a trap already recorded for one value (the backend, read after the init) applies to every
    value the same call computes;
  - a value 8.7.x reports as `#f`, the request size, is written by version in every test that
    reads it.

### 2026-11-02 — M7 slice 2: server credentials (PR #43, `fccfea5`)

- **Measured first** (the plan, §5.1; [`research/m7/slice2/`](research/m7/slice2/)), by an Opus
  agent, through the engine on a prototype, on the five Linux lanes, two runs each, then under
  the memory gate's Valgrind on Ubuntu's 8.5.0. Among its answers:
  - CR LF in a Bearer token wrote a header of its own on all five;
  - 8.23.0 sends nothing for empty credentials, and percent-encodes a Digest user name's bytes
    outside 0x20 to 0x7E while hashing them raw;
  - a Digest `post` to a server that never challenges is sent twice;
  - libcurl counts every auth round against `MAXREDIRS`, and 7.85.0, whose default is -1, sent
    90,712 requests in 5 s to a server answering 417 for ever.

  I reran its Guix lane, which matched, and a change I planted in a copy was flagged.
- **Decided by the maintainer, 2026-11-02,** each the recommended option (ADR-0036, amended):
  credentials are UTF-8; every control byte is refused, and `:` in a Basic user; empty
  credentials are refused; every transfer pins `MAXREDIRS` at 30, owned.
- **Built** (the plan, §5.2) by an Opus builder:
  - the `credentials` key at both levels, dropped across origins, carried by every hop;
  - `credentials-settings` and the five reasons;
  - `HTTPAUTH`, `XOAUTH2_BEARER` and `AWS_SIGV4` owned, `MAXREDIRS` pinned;
  - the origin's `/auth` on every face, `/raw/auth417`, and its Digest arithmetic held twice, by
    `--selftest` in Node and by `tests/auth-testing.sls` in Scheme;
  - test-auth, and README.org's "Giving credentials".

  It found that libcurl resends after a 417 only on a connection it keeps. I reproduced it with
  curl's own tool on 8.20.0, then recorded it as a trap: kept, 51 requests and 47; closed, one
  request and its 417 ([`c417-guix-8.20.0.log`](research/m7/slice2/verify/results/c417-guix-8.20.0.log)).
- **Reviewed** (Opus, read-only): two majors, each reproduced before its fix
  ([`review/`](research/m7/slice2/review/)):
  - a token handed to an assertion printed its request's password, and another live request's
    Bearer token through the engine's table. Every record that holds a request, a plan, a token,
    an engine or credentials is now opaque; the probe printed `YES` before, `no` after;
  - test-auth passed a scan that skipped a value's first byte, and an `Authorization` check that
    read the first header alone: AGENTS.md's every-position trap, back from M2.
- **Mutants I watched fail,** on the final tree: the scan from position 1; the `Authorization`
  check on the first header alone; a token record left transparent.
- **Checks,** on the final tree: in the container, `make test` 37 of 37, and test-auth under the
  memory gate; the changed suites on the floor, openssl, gnutls and current Docker lanes, 13 of
  13 each; the leak probe, `no` on every line.
- **CI:** at `30c053a`, seven jobs passed, and the floor failed in slice 1's test-version: one
  connection where two were expected for a batch to `h2`
  ([log](research/m7/slice2/verify/results/ci-floor-30c053a.log)). It passed 5 of 5 on the floor
  lane here, and 6 of 6 at half a CPU; its cause is not known, and it stays open. At `cf3a567`
  the memory job failed in M6's test-upload, a raw kept 413 on 8.5.0 ending `own` where its row
  said `waits` ([log](research/m7/slice2/verify/results/ci-memory-cf3a567.log)). **Decided by
  the maintainer, the recommended option:** fixed on the PR, the cell held to `either 413` as its
  HTTP/2 neighbour is. At `bba3ca1` all eight jobs passed.
- **The Mac ran it, 2026-11-02:** `make test` 36 of 37 at `30c053a`, test-auth printing three
  missing 8.7.1 rows ([log](research/m7/slice2/results/mac-8.7.1-make-test.log)); a second
  run printed the same three ([log](research/m7/slice2/results/mac-8.7.1-test-auth-2.log)); at
  `cf3a567`, with them, test-auth passed, 66 of 66
  ([log](research/m7/slice2/results/mac-8.7.1-test-auth-3.log)).
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measurements | 817k | 65 min |
  | `MAXREDIRS` addition | 33k | 5 min |
  | builder | 901k | 109 min |
  | adversarial review | 386k | 30 min |
  | builder, fix round, resumed | 160k, the resume's line | 88 min |
- **Learned:**
  - both majors came from my brief: it held "never carry a secret" to refusals alone, and named
    no test trap. A brief now names the traps that apply, and a safety rule's every exit;
  - the PR opens once the Mac's rows are committed, so CI runs once (the maintainer, after this
    PR's second full run);
  - CI's runner found two timing races in older suites that never failed here.

### 2026-11-02 — M7 slice 1: the HTTP version (PR #42, `5fe3150`)

- **Measured first** (the plan, §4.1; [`research/m7/slice1/`](research/m7/slice1/)), by an Opus
  agent, through the engine on main's `src/`, and on a prototype for a named proxy, on the five
  Linux lanes, two runs each. It matched ADR-0034's C probe cell for cell, and added:
  - `1_1` to the `h2`-only face fails 35 with nothing sent;
  - prior knowledge through a proxy that does not tunnel is ignored on all five, the request
    HTTP/1.1 in absolute form, and spoken as HTTP/2 inside a tunnel;
  - `SSL_ENABLE_ALPN` 0 turns HTTP/2 into HTTP/1.1, and `ALTSVC` moves a later transfer to
    another port, host and version;
  - two requests submitted together by prior knowledge to h2c share one connection on 7.85.0
    alone.

  I reran its Guix lane, which matched, and a change I planted in a copy was flagged.
- **Moved to slice 3:** `prior-knowledge-through-proxy`. No request names a proxy before slice
  3, so no test of the refusal could fail (the plan, §3.2).
- **Built** (the plan, §4.2) by an Opus builder:
  - the `http-version` key at both levels, carried by every hop;
  - `version-settings`, `prior-knowledge-over-https` and the two constants;
  - `HTTP_VERSION` owned, with `SSL_ENABLE_ALPN`, `ALTSVC` and `ALTSVC_CTRL` (ADR-0009,
    amended);
  - test-version, 27 tests, and README.org's "Choosing the HTTP version".

  It found that prior knowledge to an HTTP/1.1 server fails 55 under Valgrind, mostly, where
  natively it fails 52, 56 or 16 by version. So each row is a set of codes (ADR-0034, amended;
  a new trap), and its logs are in [`valgrind-race/`](research/m7/slice1/valgrind-race/).
- **Reviewed** (Opus, read-only): no blocker and two majors, each reproduced before its fix
  ([`review/`](research/m7/slice1/review/)):
  - `ALTSVC_CTRL` alone moved a 417's resend inside one transfer to the alternative, which the
    measurement, reading it across transfers, could not see. It is owned.
  - The carried-redirect test passed with the key dropped: its hop reused the first leg's pooled
    HTTP/2 connection. Its hop now goes to `localhost`, and I watched it fail under that mutant.
- **Mutants I watched fail:** the refusal off; `http/2` as `2_0`; the hop dropping the key;
  `ALTSVC_CTRL` unowned.
- **Checks,** on the final tree: in the container, `make test` 36 of 36, twice; the eight
  changed suites on the floor, main, gnutls and current Docker lanes, twice; test-version under
  the memory gate. CI passed all eight jobs at `45e7ea4`.
- **The Mac ran it, 2026-11-02:** `make test` 35 of 36 at `fd9394e`
  ([log](research/m7/slice1/results/mac-8.7.1-make-test.log)). test-version printed 8.7.1's
  missing row, two connections for a batch by prior knowledge, which `45e7ea4` added. Its rerun
  passed test-version, 27 of 27
  ([log](research/m7/slice1/results/mac-8.7.1-test-version-2.log)).
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measurements | 437k | 37 min |
  | builder | 576k | 63 min |
  | builder, fix round, resumed | 68k, the resume's line | 20 min |
  | adversarial review | 336k | 18 min |
- **Learned:**
  - an option measured across transfers can still act inside one: my brief tested `ALTSVC_CTRL`
    on fresh handles alone;
  - a test of what a hop carries must send the hop where the first leg's connection cannot
    serve it;
  - a failure's code can race one way natively and the other under Valgrind, so a row is read
    both ways;
  - two of my record lines outran the logs, a lane count and a cause stated as fact; and
    evidence left in `build/` is no kept log.

### 2026-11-02 — the M7 plan (PR #41, `c238fe7`)

- **The plan and five records:** the [M7 plan](2026-11-02-m7-plan.md), and ADR-0033 to
  ADR-0037, each decided by the maintainer, the recommended option, from two surveys and four
  probes on the five Linux libcurls ([`research/m7/`](research/m7/)). Under Now, above.
- **Reviewed** (Opus, read-only): no blocker, eleven majors and sixteen minors, answered in the
  plan's §11. The maintainer then answered four of its questions (§9).
- **The Mac ran the four probes** against 8.7.1 on the plan's branch: no decision moved (§7).
- **Subagents:** in the plan's §11.

### 2026-11-02 — CI skips `.plans/` alone (PR #40, `feef58a`)

- A pull request or a push to `main` whose changes all lie in `.plans/`'s own files or
  `.plans/research/` runs no CI. `.plans/decisions/` still runs every job, since
  test-collect-safe reads the records. It also carried PR #39's close-out.

### 2026-11-01 — CI's first runs, four failing suites (PR #39, `80bb2a9`)

- **What failed** ([research](research/ci-first-run/)). CI ran for the first time on PR #38,
  and four suites failed across its runs and `main`'s push, each at a test already on `main`:
  - main's `wire-probe-reset` peer check read a FIN where the probe had reset: its stand-in
    server judged by Node's events, and CI's Node 22.23.4 bundles libuv 1.51.0, which reads a
    reset that comes with the last data as an end. The stand-in now blocks its loop as each
    connection arrives, and reads its fd once on each end, as the probe does;
  - the floor's GET of 100,000 headers outlasted test-transfer's 60 s bound once: libcurl's
    `curl_easy_nextheader` walks every header on each call, and 7.85.0 caps none, so it took
    30 s of CPU here. The case is now 50,000, past every newer libcurl's cap, 7.3 to 7.7 s on
    7.85.0, and 8.7.1 refuses it with 56, as it did 100,000;
  - the current lane's full-buffer upload never filled, 3 runs of 3. Its fill waited for a
    further 500 ms with nothing taken after a put timed out, and on the runner libcurl had
    taken one 64 KiB piece more by the end of each of the fill's one-second rounds, which PR
    #39's first run traced; 8.5.0 stalled at once there. The fill now asks only that nothing
    be taken through the put's own 500 ms bound, and still fails when the sink's hold is
    ignored. PR #39's second run passed it, stalling at 550 ms. CI prints the runner's kernel
    and TCP buffers;
  - test-retry's live check of a retry that runs out of time failed under Valgrind on the
    runner, 2 memory runs of 3: the first attempt's connect timeout of 900 ms came about
    540 ms late, past the 500 ms it had to spare, which half a CPU reproduced here. It is now
    2,000 ms of a 3,500 ms bound, 1,400 ms to spare, and PR #39's second run passed every job;
  - the memory lane failed two of test-upload's tests in each of two runs, which its output did
    not name. `make test-memory` now prints a failing suite's FAIL lines, with their expected and
    actual values, each line once, and `check-memory-gate` holds that. PR #39's third run named
    one: the head's body-asked bit read `#f` for `/raw/answer`, whose answer, written as the head
    arrives, came before libcurl's first ask, the race slice 2 met at accept. That case now
    asserts its bit is whether the read callable was ever asked. Whether it was one of the two,
    and what the other was, is not shown.
- **Watched failing,** each fix against its mutant, by the logs in the research's `results/`:
  - test-curl-testing's stand-in without its fd read fails on Node 22.23.4 and 20.10.0, as CI
    did, and a probe that destroys where it should reset fails it;
  - 7.85.0's header cell set to 49,999 fails the by-version test by name;
  - the new fill fails with the sink's hold ignored, slice 2's `hold-ignored`, `never-full`,
    on 8.23.0 and 8.5.0;
  - the body-asked bit always `#f` fails, `raw-answer` `(bit #f ask #t)`;
  - test-memory printing a FAIL line twice, and printing the whole log, each fail
    `check-memory-gate`, 38 ok and 1 FAILED.
- **Not reproduced here:** the runner's slow take from a full buffer, which origin mutants that
  drained the sink a little each second or each 700 ms did not show; nor `/raw/answer`'s race,
  which a hold before the request does not order, and which Valgrind at half a CPU did not
  flip. CI's runs are their only evidence. test-retry's late timeout did reproduce, under
  Valgrind at half a CPU.
- **Checks,** on the final tree: in the container, `make test` 35 of 35 with its checks; the
  changed suites passed on the five Linux lanes, the container's and in Docker the floor, main,
  gnutls and current, and under Valgrind. CI passed all eight jobs at `1a8fcb5` and `c080ca3`.
  The last commit, `0122f6d`, added records alone, so I cancelled its run before the merge.
- **The Mac ran it, 2026-11-01,** at `c080ca3`: `make test` 35 of 35
  ([log](research/ci-first-run/results/mac-8.7.1-make-test.log)). test-transfer held 8.7.1's
  50,000 cell, test-curl-testing's stand-in passed there, and the new fill stalled at 917,504
  bytes at 519 ms, under half the Linux lanes' 2 MiB.
- **Reviewed** (Opus, read-only): no blocker, two majors and five minors, each answered. The
  majors: my records read the fill's own one-second rounds as the kernel's times, and some
  numbers had no kept log, PR #39's memory run among them. Among the minors, the gate check
  passed a test-memory that printed the whole log; it now fails one. The review was wrong
  once: it read a cancelled memory lane as passed.
- **Subagents,** one, Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | adversarial review | 234k | 17 min |
- **Learned:**
  - every lane here passed, as it ran, what the runner failed: the runner's pace, natively and
    under Valgrind, and its kernel's buffers differ from this host's and Docker's, so CI is a
    lane of its own;
  - a gate that does not name a failure costs a run to name it: two memory runs failed
    test-upload's tests unnamed;
  - a seam that does not reproduce the failure cannot stand as its test: neither drain mutant
    nor the hold did, and slice 2's `hold-ignored` gave the kill;
  - a denied command runs none of its parts: the PR body it would have written was never saved,
    and I told the maintainer it was;
  - a records-only push ran all eight jobs, which the maintainer called expensive: records now
    ride with code, and `.plans/` alone runs no CI (PR #40).

### 2026-11-01 — M6 slice 3: the high level's streams (PR #38, `969e981`)

- **Measured first, 2026-10-31** (the M6 plan, §6.1, as measured;
  [`research/m6/slice3/`](research/m6/slice3/)), by an Opus agent, on main's own `src/` with a
  drive of its own at the low level, on the five Linux lanes and under Valgrind on 8.5.0 and
  8.20.0:
  - on 7.85.0 and 8.5.0 libcurl never asks for the body after an early head of 300 or more,
    but does after an early 200 kept alive, so the final head is fed whenever libcurl asks; my
    brief had said never, which the plan had said of a hop alone;
  - a port that does not feed stalls a full-duplex server on every lane;
  - strict alternation of the drive's waits costs one bound per 64 KiB; waiting 0 ms on a side
    while the other has just moved bytes gave 24 to 213 MB/s at a 10 ms bound.

  I reran its counts from its logs. Its server sent `Location` with its 3xx alone, so I crossed
  them ([`verify/`](research/m6/slice3/verify/)): on 8.20.0 and 8.23.0 an HTTP/2 3xx while a
  body is owed never ends, whole bodies too, so main's `http-request` meets it, and curl's own
  command-line tool does too.
- **Decided by the maintainer, 2026-10-31 and 11-01,** each the recommended option (ADR-0031,
  amended):
  - a call that sends a body cancels each hop at its head;
  - libcurl's defect is documented, pinned by version and reported; a curl bug report is
    drafted for the maintainer to file ([draft](research/m6/slice3/verify/curl-bug-report.md));
  - a producer's piece past `body-length` is `&http-request-error`;
  - a streamed call whose retry runs out after its hop was cancelled fails with
    `&http-timeout`.

  I accepted asking the producer for its end once its puts reach the length, since libcurl has
  asked by then.
- **Built** (the plan, §6.2, as built;
  [`research/m6/slice3-build/`](research/m6/slice3-build/)), by an Opus builder, with an origin
  agent and a review of its own:
  - `call-with-response-port`, and a producer as `body` with `body-length`;
  - the head's predicate, checked on every response row of `exchange-step`'s tables;
  - hops cancelled at their head in a streamed call that sends a body;
  - `body-not-replayable` and `stream-in-group`;
  - test-stream-call, 77 tests, with its escape child.

  The origin gained `/raw/answer-at` with `/raw/release`, `/raw/mirror`, `/raw/seq`, `/raw/cut`,
  `/raw/sunk` and HTTP/2's own, each held by test-origin or test-origin-tls. README.org says how
  to stream each way.
- **Reviewed twice** (Opus, read-only), each finding reproduced before its fix round:
  - the adversarial review: no blocker and four majors. A Ctrl-C landing as the producer
    returned lost its piece, and a chunked upload succeeded with a corrupt body; a failure with
    no head after the producer was called was untested; a survivor said unreachable was
    reachable; and the hop's draw was unchecked;
  - the scoped review: no blocker and one major, a test seam that kept the last call's body
    alive, 64.1 MB. Among its minors, an escape in the producer's before thunk cancelled the
    transfer.
- **Mutants:** on the final tree, 74 in the container, 68 killed, the 6 survivors each accounted
  for in the plan's §6.2; 7 lane mutants, in 12 runs, all killed; and of mine, 7 killed by the
  tests named for their rules.
- **Checks,** on the final tree: in the container, `make test` 35 of 35, with check-seam,
  check-suites and check-floors; in Docker, the floor, main (with check-variadic), gnutls and
  current lanes 35 of 35 each, and the memory lane 35 of 35.
- **The Mac ran it, 2026-11-01** (the plan, §7): 33 of 35. test-stream-call's two by-version
  tests printed 8.7.1's rows, which are added: 8.7.1 ends the HTTP/2 3xx, and asks with the head.
  Its refused connect made one transfer, by 8.7.x's unknown request size, which the test now
  holds. test-origin's hold never saw its release: on the Mac two threads' `system` calls run one
  after the other, which a timing check then measured (`traps.md`). The probe now starts through
  `open-process-ports`. The rerun passed test-stream-call and test-origin, 77 and 327, and
  Apple's curl 8.7.1 ended the bug report's 303 at once.
- **CI ran for the first time, on this PR.** Its last run passed six jobs of eight; current and
  memory failed in test-upload, and an earlier run failed main's test-curl-testing and the
  floor's test-transfer, each at a test already on `main`. **Decided by the maintainer:** merge,
  and fix CI next (above, under Now).
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measurements | 654k | 168 min |
  | builder | 858k | 188 min |
  | the builder's origin agent | 478k | 94 min |
  | the builder's internal review | 366k | 20 min |
  | adversarial review | 339k | 21 min |
  | builder, fix round, resumed | 223k, the resume's line | 100 min |
  | scoped review of the fixes | 334k | 25 min |
  | round 5, resumed | 455k, the resume's line | 108 min |
- **Learned:**
  - checking the measurement found a libcurl defect in main: a server that varied the status
    and `Location` together could not say which one libcurl answered;
  - my brief erred again, applying the plan's rule for a hop to every early head, and the
    agent's evidence caught it;
  - the reviews found four escape windows of one class the plan never listed, the fourth once
    the brief named the class and asked for every instance;
  - a survivor's account needs checking as a kill does: two were wrong;
  - a test-only seam kept 64 MiB alive in production code, and only a probe showed it;
  - the Mac found what no Linux lane can, `system` run one at a time, and a new test that forgot
    an 8.7.x rule another suite already held.

### 2026-10-31 — M6 slice 2: the request stream (PR #37, `777fa68`)

- **Measured first** (the M6 plan, §5.1, as measured;
  [`research/m6/slice2/`](research/m6/slice2/)), by an Opus agent, on a prototype of the plan's
  §3.3 and the send half of §3.4 and §3.5, two runs on each of the five Linux lanes, and under
  Valgrind on 8.5.0 and 8.20.0:
  - the framing held: 320 transfers of 320 whole by SHA-256, with no `Expect` nor
    `Content-Type` sent;
  - an early answer ends the transfer, or not, by version, which §3.7's six new rows say;
  - with `FRESH_CONNECT` no dead pooled connection was met, 100 of 100, and every resend after
    a byte was handed ended `body-not-replayable`, 70 of 70;
  - 8.5.0 resent a refused HTTP/2 stream with no seek in 4 runs of 8, and only the prerequest
    callable refused it;
  - 7.85.0's poll spun during a paused HTTP/2 upload, which the pacing answers;
  - a paused receive stops an HTTP/2 send on every lane.

  It also found a defect in main, which I reproduced on main's own `src/`: the unpaced and
  unmultiplexed test engines failed at their first resume, since slice 1's tests only cancelled
  on them. Nothing needed a decision.
- **Decided by the maintainer, 2026-10-31,** each the recommended option (ADR-0030, amended
  twice):
  - a put past `body-length` fails the transfer, read where the outcome is, since libcurl calls
    the read callable no more once it has the length;
  - slice 2 builds the head's body-asked bit, `curl-head-body-asked?`, which slice 3's
    at-most-once rule reads; the plan had given it no slice and no accessor;
  - its `#f` case is measured and pinned now, not left to slice 3.
- **Built** (the plan, §5.2, as built), by an Opus builder, its origin work by an Opus agent of
  its own in a tree copy:
  - the `body` `stream` and `body-length` keys;
  - the read, seek and prerequest callables, their options and `FRESH_CONNECT` owned;
  - `curl-token-room-wait`, `curl-token-put-piece!`, `curl-token-end-body!`,
    `curl-token-body-count` and `curl-head-body-asked?`;
  - `body-length-mismatch` and `body-not-replayable`;
  - the seamed engines' resume fixed, and a race in the probe seam's arming.

  `tests/origin.mjs` gained the sinks, `/raw/answer`, `/answer`, `/refuse` and `/raw/arm`,
  each held by `test-origin`. `test-upload` holds 58 tests. README.org says how to send a body
  as it is produced. ADR-0009, ADR-0013 and ADR-0030 are amended.
- **Reviewed twice** (Opus, read-only):
  - the adversarial review: no blocker, one major and a set of minors. The major: every
    by-version test, slice 1's `spin-rows` too, built both its sides from "no row" on a libcurl
    it had no row for, so it passed there, and the Mac's run would have measured nothing. A
    missing row now fails, printing the row. Among the minors: "once" was untested, and a put
    answered `done` before its token was done;
  - the scoped review of the fix round: the body-asked test could not tell the bit from "the
    body streams and is not empty". An answer written as the origin accepts raced libcurl's
    request: natively libcurl's went first, 100 of 100, and under Valgrind the answer did, 20
    of 20. With the engine's thread held after connect by a private seam, the bit reads `#f` on
    7.85.0 and 8.5.0 and `#t` on 8.20.0 and 8.23.0, pinned by version.
- **Mutants:** of the builder's 49 on the first build, 44 were killed; the three later rounds
  killed their 22, `close-ignored` and the review's body-asked mutant among them. Four survive,
  each accounted for in the plan's §5.2. The origin's 64 were all killed. Of mine, 6 were killed
  on Guix's 8.20.0, the outcome's refusal ignored on 7.85.0 and 8.5.0 too; and on the final tree,
  8.20.0's rows deleted failed all four by-version tests.
- **Checks,** on the final tree: in the container, `make test` 34 of 34, with check-seam,
  check-suites and check-floors; in Docker, the floor, main, gnutls and current lanes 34 of 34
  each, and the memory lane 34 of 34.
- **The Mac ran it, 2026-10-31** (the plan, §7): `make test` passed 33 of 34, test-upload
  failing only its two tests with no 8.7.1 row, each printing the row it measured, which was
  added. The rerun held every cell but HTTP/2's 200, sized, which ended 55 where it had ended
  200, so that cell asserts the wait alone. The third run passed test-upload, 58 of 58.
- **Subagents,** every one Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | measurements | 782k | 87 min |
  | builder | 930k | 295 min |
  | the builder's origin agent | about 452k | about 55 min |
  | the builder's internal review | about 381k | about 21 min |
  | adversarial review | 466k | 32 min |
  | builder, fix round, resumed | 945k, the resume's line, not the round's | 72 min |
  | scoped review of the fixes | 251k | 19 min |
  | round 3 | 102k | 42 min |
  | round 4 | 206k | 36 min |
- **Learned:**
  - measuring first found a defect in main again, in a path slice 1's tests never reached;
  - both of the maintainer's decisions came from gaps in the plan, not in the code: a put past
    the length once libcurl stops reading, and a bit with no owner;
  - the review's major was a pattern slice 1 had shipped: a by-version test whose two sides
    agree on "no row" measures nothing;
  - a test of a bit must be watched failing against a constant: the hold seam came from that,
    and with it the race at accept, which Valgrind flips;
  - one run cannot give a row: the Mac's second run split a cell the first had pinned.

### 2026-10-30 — M6 slice 1: the response stream, resume and the paced poll (PR #36, `f0c69d3`)

- **Measured first** (the M6 plan, §4.1, as measured;
  [`research/m6/slice1/`](research/m6/slice1/)), by an Opus agent, on a prototype of the plan's
  §3.2 to §3.5, a patch on a copy of `src/`, on the five Linux lanes and under the memory gate's
  Valgrind on 8.5.0 and 8.20.0:
  - pacing cut 8.5.0's CPU over a 3 s pause from about 3,000 ms to 23.5 to 39.2 ms, and a submit,
    a cancel or a resume during a pause acted within 1.251 ms natively;
  - the head read in the header callable equalled `finish-transfer`'s on every face;
  - the lent take lost nothing in 90 cases of 90;
  - 64 MiB streamed whole within 1.63 s natively and 9.48 s under Valgrind;
  - `curl_easy_pause`'s gzip replay ran up to 21.6 ms and, bound plain, held collections, so
    it is bound `__collect_safe`.

  And Guix's 8.20.0 reads back, inside `curl_multi_perform`, a wakeup made before it, so the
  poll after waits up to 1000 ms. The agent placed the read in `curl_multi_poll`. Its own
  control, a wakeup made after the perform and kept, said otherwise, and my trace with marks
  around each call placed it in the perform.
- **Decided by the maintainer, 2026-10-30,** the recommended option: the engine looks at its
  queue between its read and its poll, and skips the poll when a message is queued (ADR-0012,
  amended).
- **Built** (the plan, §4.2, as built), by an Opus builder:
  - the `stream-buffer` key, the head and its header callable, the buffered write callable;
  - the resume message and step, the look, the paced poll;
  - the lent take, `curl-token-next-piece`, the port;
  - `pause-failed` and `stream-with-rounds`;
  - `CURLMOPT_PIPELINING` at 0 on 8.7.x.

  `tests/origin.mjs` gained the raw pattern, stall and early scripts, a CONNECT tunnel and
  `/connection`, each held by `test-origin`. `test-stream` holds 73 tests. README.org says how
  to read a response as it arrives. ADR-0009, ADR-0012 and ADR-0013 are amended.
- **Reviewed twice** (Opus, read-only):
  - the adversarial review: one major and six minors. The major: a caller's
    `Expect: 100-continue` makes libcurl resend inside one transfer on a 417, so a stream
    published the 417's head and the resend's body; a stream now refuses one, matched as the
    floor matches (the plan, §3.2);
  - the scoped review of the fixes: four minors, which I fixed. The port's docs still
    overclaimed its thread rule: another thread's over-reading `get-bytevector-n` loses the
    bytes Chez had buffered, now pinned.
- **Mutants:** 70, over four rounds, every one killed on the final suite. `no-look` waited
  1,005.116 ms for a message queued in the perform; `resume-sleeps-100ms` failed the delay bound
  on every lane; the paced poll's four conditions are each killed on every libcurl through a
  probe seam, beside the CPU bound on 8.5.0. One of mine first passed wrongly: I ran a copy
  through the main tree's `scripts/guix-env`, which mounts its own repository.
- **Checks,** on the final tree: in the container, `make test` 33 of 33, check-seam,
  check-suites and check-floors; in Docker, the floor, main, gnutls and current lanes 33 of 33
  each, and the memory lane 33 of 33, `check-memory-gate` in 33 cases. `test-curl-testing`
  failed once on the current lane: an origin stub that announces garbage wrote nothing within
  5 s, under load. It passed in every later run, and is carried.
- **The Mac ran it, 2026-10-30** (the plan, §7):
  - the multiplexing probe passed: each HTTP/2 transfer on a connection of its own, and neither
    a paused stream nor a write error failed the other;
  - `make test` passed 32 of 33: 8.7.1 hands a chunk refused inside the replay to the write
    callable again after `curl_easy_pause` answered 23, and the stream took it past the
    failure. The callable now refuses every call once a reason is recorded (`80304e9`), and the
    rerun passed `test-stream`, 73 of 73.
- **Five subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | measurements | Opus | 682k | 94 min |
  | builder | Opus | 936k | 152 min |
  | adversarial review | Opus | 449k | 25 min |
  | builder, fix round | Opus | 373k | 119 min |
  | scoped review of the fixes | Opus | 277k | 14 min |
- **Learned:**
  - measuring first found an engine-wide flaw: Guix's lost wakeup had cost submits and cancels
    since M3, and only resumes made it common enough to see;
  - an agent's numbers can be right while its mechanism is wrong; test the mechanism against
    the agent's own controls before it goes into a record;
  - both reviews' findings were gaps in my brief, not in the builder's code, and each needed a
    probe against libcurl or Chez to show;
  - the Mac found an 8.7.1 behaviour no Linux lane can show, before the merge.

### 2026-10-29 — M5 slice 4: the request group and `http-parallel` (PR #33, `3f32151`)

- **Measured first** ([`research/m5/group/`](research/m5/group/)), through `(curl)` alone, one
  engine and one mailbox per group, 20 drips of about 500 ms, 3 runs each, on the five Linux
  libcurls:
  - all at once, the group ended in 506 to 516 ms; at most 2 live, in 5,063 to 5,080 ms;
  - under the memory gate's Valgrind, on 8.20.0 and 8.5.0: 547 to 716 ms, and 5,112 to
    5,145 ms.

  So the plan's bounds hold under Valgrind too, and a suite need not know it runs there
  (the plan, §7.1).
- **Built:** `call-with-request-group`, `go`, `http-await`, `http-pending?`,
  `http-pending-done?`, `http-pending-cancel`, `http-parallel` and `&http-group-error`, by
  the plan's §3.7 and the gaps its brief and reviews filled (§3.7, as built): the group's
  record changed only in critical sections that wait for no transfer, each token stepped
  once from a live set, slots and a FIFO queue on each call's clock, and the join's two
  winds. `(curl)` gained `curl-request-check`. `tests/origin.mjs` gained `/raw/hold` and
  `/raw/most`, held by `test-origin`; `test-group` holds 65 tests. On the final tree, 20
  calls of 500 ms ended in 508 to 512 ms natively and 553 to 764 under the memory gate's
  Valgrind, and at a limit of 2 in 5,043 to 5,055 and 5,122 to 5,128 ms, 3 runs each
  ([`research/m5/group/timing/`](research/m5/group/timing/)). README.org says how calls run
  at once.
- **Decided by the maintainer, 2026-10-28,** the recommended option: `http-parallel` checks
  every spec before any submit by a new `(curl)` export, `curl-request-check`, a submit's
  own checks without the submit, so the scheme rule keeps one owner and the environment's
  refusal comes before the batch too (ADR-0023, amended). The builder had built `(curl)`'s
  URL condition through the record layer instead.
- **Reviewed three times** (Opus, read-only), each round's fixes reviewed after them:
  - the adversarial review: no blocker, three majors and eight minors. The majors: a raise
    inside a call's critical section stranded the call, so the join and every await hung;
    and no test held an escape from the join's own wait, nor the turn's sections, each
    shown by a surviving mutant. Among the minors: a cancel's exemption from the join's raise
    depended on whether a turn had seen the failure;
  - the scoped review of the fixes: one major, a Chez engine's expiry then its resume let
    `http-parallel` enter and submit calls into its closed group, then fail on a cancel's
    answer, and let `go` enter a call there; and eight minors, four of the five surviving
    mutants among them, shown killable;
  - the narrow review of round 2: six minors, `go`'s `closed` raised inside its entry's
    section, where a handler ran with interrupts off, among them.
- **Mutants:** the builder's campaign, 111 rerun on the final tree, kills 110; the one
  survivor mutates a branch no path reaches, now an assertion. Of mine, 3 of the first tree
  (one survived: a queued call's deadline missed by up to 100 ms), 3 on `curl-request-check`
  and 2 of round 2 (both survived, each a documented outcome no test pinned), each now
  failing a named test.
- **Checks,** on the final tree: in the container, `make test` 32 of 32 and check-seam (21
  libraries), and `test-group` under the memory gate 3 of 3, 65 tests each; in Docker, the
  floor (7.85.0), main (8.5.0), gnutls and current (8.23.0) lanes 32 of 32 each, and the
  memory lane 32 of 32, with `check-memory-gate` 33 of 33. Round 2's lanes failed
  `test-mailbox`'s deliver-escape child once on the floor lane, under load, which then passed
  3 of 3 reruns: a timing assumption older than this slice, carried (the plan, §10).
- **The Mac ran it, 2026-10-29:** the group probe ran 518 to 522 ms all at once, and 5,129 to
  5,140 ms at most 2 live; `make test` passed 31 of 32, `test-group`'s 65 tests among them,
  `test-url-location` failing only for the row it printed, added on slice 2's branch; rerun
  that day with the row, 32 of 32, the run M5's end needs (the plan, §9).
- **Four subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | builder, the build and three fix rounds | Opus | 632k, 815k, 959k and 222k, as each round reported | 163 + 135 + 184 + 191 min |
  | adversarial review | Opus | 358k | 32 min |
  | scoped review of the fixes | Opus | 317k | 24 min |
  | narrow review of round 2 | Opus | 275k | 23 min |
- **Learned:**
  - measuring first overturned the plan's premise: Valgrind barely slows a group whose time is
    the origin's waiting, so the slice needed no way for a suite to know where it runs;
  - a gap my brief filled, "a cancel of an ended call does nothing", contradicted the plan's
    "a call the caller cancelled raises nothing there" whenever a turn had seen the failure:
    the adversarial review caught a flaw in the brief, as it is there to;
  - a sweep held by invariants alone accepts any outcome the invariants allow: two of my
    mutants, a documented outcome swapped for another, passed it, and needed deterministic
    tests;
  - most findings were in the claims around the code, the docs' waits and tie order among
    them, not in the code;
  - my lane copy left out `.plans/`, which `test-collect-safe` reads, and three lanes failed for
    it: a copy for the lanes holds what the tree holds.

### 2026-10-29 — M5 slice 3: retries (PR #32, `dd5e7fe`)

- **Measured first** ([`research/m5/retry/`](research/m5/retry/)), through an engine per
  transfer against a probe server of plaintext, TLS and HTTP/2 faces, on the five Linux
  libcurls: the request size is 0 exactly when nothing was sent, on every face; a close or
  a reset is send-receive and a stall a timeout on all five; an HTTP/2 `GOAWAY` is
  send-receive on 8.5.0 alone, a protocol error elsewhere; and libcurl resends a stream
  HTTP/2 refused five times, a `post` among them (ADR-0022 and ADR-0026, amended
  2026-10-28).
- **Built:** `make-http-retry` and the `retry` key; the rules in the exchange's core, the
  backoff, full jitter and `Retry-After` in RFC 9110's three date forms; each session's
  time-seeded generator under a mutex of its own; the shell's wait, a take from an empty
  mailbox; `/raw/retry` and `/raw/attempts` at the origin; check-seam's two generator names,
  kept to `(http-client private call)`; `test-retry`, 81 tests. `(curl)` gained
  `curl-token-outcome`, a done token's outcome as data (ADR-0021, amended).
- **Reviewed three times** (Opus, read-only), each round's fixes reviewed after them:
  - the first review: one blocker, a `&curl-error` the caller's interrupt handler raised
    during the await read as the transfer's failure, so a `post` was resent while the first
    still ran; one major, a retry taken with almost no time left, which lost the response
    it retried; and ten minors, each fixed or recorded;
  - the scoped review of the fixes: two new majors, the blocker's fix re-awaiting the token
    inside its guard's clause, where a handler's raise was lost or misread (100 of 100 calls
    in an assertion under a storm of raises), and "ran out" raising a failure that said
    nothing was sent for a retry that had sent its request; and a minor, a retried 3xx;
  - the narrow review of round 2: four minors, a timing margin, an overclaiming sentence
    and two test gaps, each fixed.
- **Decided by the maintainer, 2026-10-28,** each the recommended option: a retry that runs
  out of time answers what it retried, but only when the retry sent nothing (ADR-0026,
  amended twice); a policy retries statuses from 400 to 599 alone; and `(curl)` exports
  `curl-token-outcome`, which the drive reads after an unguarded wait (ADR-0021, amended).
- **Mutants:** the builder's 61, 13 and 5 over its three rounds, and 8 of mine, 4 on the
  retry rules, 2 on `curl-token-outcome`, 1 on the kept outcome and 1 on the close test, each
  failing a named test.
- **Checks,** on the final tree: in the container, `make test` 31 of 31 and check-seam (21
  libraries); in Docker, the floor (7.85.0), main (8.5.0), gnutls and current (8.23.0)
  lanes 31 of 31 each and the memory lane 31 of 31, with `check-memory-gate` 33 of 33, on
  round 2's tree; then, after the narrow review's fixes, `test-retry`, `test-mailbox` and
  `test-library-loading` on all five lanes, and `test-retry` under Valgrind 3 of 3. Round
  2's tree failed `test-retry` once under Valgrind, on the very margin the narrow review
  had flagged, the TLS stall's first attempt; it was widened.
- **The review's probes are kept** ([`research/m5/retry-review/`](research/m5/retry-review/)),
  run before and after the second fix round: before, each of four storms lost 24 to 100
  of the handler's raises, and two ended 22 and 100 of 100 calls in assertions; after,
  none.
- **The Mac ran it, 2026-10-29:** `make test` passed `test-retry`'s 81 tests there, its 8.7.1
  rows among them. The retry probe's 40 transfers were all refused before they were queued: it
  hands each the run's CA file, which a submit refuses while Apple's LibreSSL is in use,
  and the runner set no `CURL_SSL_BACKEND`, as `make test` does. The runner now sets it on
  macOS, and the rerun that day answered all 40 with 8.20.0's and 8.23.0's classes and
  codes, an HTTP/2 `GOAWAY` a protocol error, every failure's request size `#f`, and six
  arrivals of each request HTTP/2 refused (ADR-0022 and ADR-0026, amended).
- **Four subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | builder, the build and two fix rounds | Opus | 671k | 46 + 24 + 13 min |
  | adversarial review | Opus | 357k | 22 min |
  | scoped review of the fixes | Opus | 284k | 39 min |
  | narrow review of round 2 | Opus | 247k | 23 min |
- **Learned:**
  - a guard around a wait catches the caller's own raises too, and so does a second wait in its
    clause: the blocker's first fix carried the flaw into the clause, and only the scoped review
    of the fix found it (traps.md);
  - a probe for the Mac must carry `make test`'s environment, not only its commands: the
    retry runner set no TLS backend, and its first run there measured nothing.

### 2026-10-29 — M5 slice 2: redirects (PR #31, `7c6de58`)

- **Measured first** ([`research/m5/location/`](research/m5/location/)), on the five Linux
  libcurls: each of 64 `Location` cases, made by the C probe and through an engine with
  chez-curl's own header reading, agrees byte for byte, its resolution among it; setting a
  fragment part stores its bytes unchecked, a space and 0x01 raw, and moves its hex case
  by version, where the URL written and parsed whole answers alike; and `localhost`
  reaches the origin on all five (ADR-0008, amended 2026-10-28).
- **Decided by the maintainer, 2026-10-28,** each the recommended option: a fragment is set
  by writing the URL and parsing it whole, a header's bytes encoded first
  ([ADR-0029](decisions/0029-fragment-written-then-parsed-whole.md), new); and, after the
  review below, a `Location`'s bytes are encoded the same way before they are resolved
  (ADR-0029, amended).
- **Built:** `(curl)` gained `curl-url-resolve`, a string or a header's bytes, and
  `curl-url-with-fragment`, held by `test-url-location`, 224 tests, and its own rows file;
  and `curl-url-part` reads `zoneid`. `(http-client)` follows redirects by the plan's §3.4:
  the `redirects` and `allow-downgrade` keys, `&http-redirect-error`, the rules in the
  exchange's core, the history, and the shell following each redirect with the time left.
  `tests/origin.mjs` gained `/raw/location`, a `Location` written from its query's bytes,
  held by `test-origin`; `test-redirect`, 68 tests, holds the rules, live and by tables.
  README.org says what follows a redirect.
- **Mutants:** 9 of mine on the URL functions, 9 on the redirect rules and 6 on the review's
  fixes, and the builder's 67, each failing a named test.
- **Reviewed** (Opus, read-only): no blocker, two majors and nine minors. The majors: an
  absolute `Location` with a Latin-1 byte was refused as `not-utf-8` where a relative one
  was followed, which the maintainer settled by encoding a `Location`'s bytes; and the
  records still called a bytevector reference the UTF-8 rule's second exception, which
  the encoding makes none. Among the minors, each fixed and tested: two zones of one IPv6
  address read as one host, so credentials crossed them; `Expect` survived onto a request
  with no body; three rules no test failed without; and three records' claims, one a
  count, one backed by no kept log.
- **Checks,** on the final tree: in the container, `make test` 30 of 30 and check-seam (21
  libraries); in Docker, the floor (7.85.0), main (8.5.0), gnutls and current (8.23.0)
  lanes 30 of 30 each, and the memory lane 30 of 30, with `check-memory-gate` 33 of 33.
  That full run failed `test-url-location` on 7.85.0 and 8.5.0 and under Valgrind, every
  other suite passing: its test that a string and bytes resolve alike held 0x01 and 0x7F,
  which a string sends raw and those versions refuse. I had run the suite after the
  encoding change in the container alone. The test now holds printable ASCII, and the suite
  passed on all five lanes and under Valgrind.
- **The Mac ran it, 2026-10-29,** on `feat/m5-slice-4`, which held this slice: all 64
  `Location` cases agree there, `localhost` reaches 127.0.0.1, the fragment probe and the 45
  encoded values answer as 8.5.0's, and the zone IDs as 7.85.0's and 8.5.0's;
  `test-url-location` printed 8.5.0's answers as its 8.7.1 row, added before the merge
  (ADR-0008 and ADR-0029, amended).
- **Two subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | builder | Opus | 452k | 41 min |
  | adversarial review | Opus | 412k | 21 min |
- **Learned:**
  - the measurement held every Latin-1 byte in a relative reference, and the review found
    the absolute case answered otherwise: a measurement's cases are a claim about coverage, and
    an asymmetry by position needs both positions;
  - after the encoding change I reran `test-url-location` in the container alone, and the full
    lanes then failed it on 7.85.0 and 8.5.0: a change of behaviour reruns every lane it can
    reach, not the one at hand.

### 2026-10-28 — M5 slice 1: the session and the verbs (PR #30, `d0dd8e9`)

- **Measured first** ([`research/m5/url-parts/`](research/m5/url-parts/)), through C, on
  7.85.0, Ubuntu's 8.5.0 with OpenSSL and with GnuTLS, Guix's 8.20.0 and 8.23.0: setting a query
  part changes its hex case, to lower on 7.85.0, 8.5.0 and 8.20.0 and to upper on 8.23.0,
  where a whole URL keeps it; libcurl decodes a host's `%XX`, so a UTF-8 string can come back as
  other bytes; and an empty user, password or query reads as `""` or absent by version
  (ADR-0008, amended 2026-10-27).
- **Decided by the maintainer, 2026-10-27,** each the recommended option: `params` are appended
  by writing the URL and parsing it whole
  ([ADR-0028](decisions/0028-params-written-then-parsed-whole.md), new); and a second escape as
  a session's close starts, which can leave its engine running, is documented, not prevented
  (ADR-0025, amended).
- **Built:** `(curl)` gained `curl-url-part` and `curl-url-append-query`, and every URL function
  refuses an answer that is not UTF-8, a submit's scheme check among them, held by
  `test-url-parts`, 159 tests, and its own rows file. `(http-client)` has sessions, the six
  verbs and `http-request`, the keys and their merge, the form encoding, `params`, the response,
  the conditions and the call's bound, with the exchange's functional core and the shell for
  one call, held by `test-http-client`, 72 tests. 35 mutants, the builder's, and 11 of mine each
  fail `test-http-client`; deleting either of `appended-url`'s two branches no libcurl reaches
  fails `test-url-parts`.
- **Reviewed twice** (Opus, read-only). The first review found no blocker and two majors: a
  bound over 300 s misread libcurl's own connect default as its own, and a second escape in the
  drive's after thunk skipped the cancel. The scoped review of those fixes found two more:
  compounding every condition broke a handler's resumable raise, and the connect fill lifted
  libcurl's 300 s cap. Each is fixed and tested, and their minors too.
- **Checks,** on the final tree: in the container, `make test` 28 of 28 and check-seam (21
  libraries); in Docker, the floor (7.85.0), main (8.5.0), gnutls and current (8.23.0) lanes 28
  of 28 each, and the memory lane 28 of 28 twice, with `check-memory-gate` 33 of 33. The memory
  lane found two test traps under Valgrind, each measured and fixed in the suite: a collection
  inside `test-engine`'s 50 ms window ([research](research/m5/valgrind-collect/)), and a sleep
  of no time that starved the flip tests' second thread
  ([research](research/m5/valgrind-yield/)).
- **The Mac ran it, 2026-10-28,** on `fa51098`: `make test` passed 27 of 28, every suite but
  `test-url-parts`, which printed its 8.7.1 row, 8.5.0's, added before the merge; and the
  URL-parts probe answered all 103 lines as 8.5.0 did. It also ran M4's owed checks on `main`,
  which closed M4 (Now, above).
- **Three subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | builder, the build and two fix rounds | Opus | 663k | 67 + 37 + 47 min |
  | adversarial review | Opus | 398k | 27 min |
  | scoped review of the fixes | Opus | 359k | 30 min |
- **Learned:**
  - measuring first changed the design twice: `CURLU_APPENDQUERY`'s hex case became ADR-0028,
    and a host's decoded `%XX` brought the `not-utf-8` rule into slice 1, for strings too;
  - a fix brief is design: "compound every condition" and "the time left as the connect
    timeout" were mine, written from the finding rather than from what else each would reach,
    and the scoped review found each broke something;
  - counts went into the records before they were counted, again: 59 of 62 for 56, 16 lines for
    11, and 157 tests for 159, each caught on a reread;
  - a failure seen only on the branch is the branch's until a run on `main` says otherwise: both
    memory-lane flakes were this slice's allocation and timing, found by counting what happened
    inside the test.

### 2026-10-27 — M4 slice 4: the hatch (PR #28, `d8e1225`)

- **Measured first** ([`research/m4/slice4/`](research/m4/slice4/)), through a C probe on
  the multi interface with chez-curl's pins, on five libcurls: Guix's 8.20.0 in the
  container, and in Docker 7.85.0, Ubuntu's 8.5.0 with OpenSSL and with GnuTLS, and
  8.23.0. A blob with `CURL_BLOB_COPY` and a string list freed after the easy handle left
  Valgrind clean on all five, each control caught. An Opus review classed the 200 options
  the hatch's types reach from curl's docs and source; the probe measured what the source
  could not settle (the plan, §7.1; ADR-0009, amended 2026-10-27).
- **Decided by the maintainer, 2026-10-27:** 18 more options are owned, by id: ten twins,
  `TRANSFERTEXT`, the URL's credentials and `HSTS`, the two socket options, `PROXYHEADER`
  and `HEADEROPT`; and eight kept from the hatch, which read stdin, write stdout, send
  nothing, skip the proxy field or reach later requests. `VERBOSE` and `NOPROGRESS` stay;
  only libcurl's own `"-"` modes are refused; one reason, `owned-option`, covers all.
- **Built:** `(curl unsupported)` exports `curl-request-with-options`; a request keeps
  checked copies of its options, and the engine sets them last; blobs through a counted
  `struct curl_blob` native fills, string lists counted and freed after the easy handle;
  check-seam's rule (j) and `ftype-set!` for native alone; `test-unsupported`; the test
  seam retired, each check that used it accounted for (ADR-0009, amended 2026-10-27).
- **The slice's review** (Opus, read-only) found no blocker and one major, proved in a
  copy: rule (j) closes the route through `(curl unsupported)` alone, since the procedure
  is `(curl private transfer)`'s export too, and a re-export from `(curl)` under another
  name passed check-seam and test-unsupported. test-unsupported now holds `(curl)`'s
  exports by what each is bound to, and the records say what rule (j) does. Its minors:
  the option cache's copy of a name could not be seen through the hatch, which copies
  first, and is now tested through `option-named`; and test-unsupported has no 8.7.1 blob
  row, so the Mac's `make test` fails it, printing the row, until that row is added (the
  plan, §8).
- **Checks:** on the final tree, in the container, `make test` 26 of 26, and the two
  suites the review's fixes changed under the memory gate; before those fixes, `make
  test-memory` 26 of 26. In Docker, on the final tree and before the fixes, the main
  (8.5.0), gnutls, floor (7.85.0) and current (8.23.0) lanes 26 of 26 each, and the memory
  lane 26 of 26 with `check-memory-gate` 33 of 33. The [mutation log](hatch-mutation-log.md): 39 mutants over three sweeps, 38
  failing a named check, three of them only after a fix, one the slice's own sweep found
  and two the review's, and one equivalent.
- **Two subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | twin review of the 200 options | Opus | 468k | 38 min |
  | adversarial review | Opus | 230k | 16 min |
- **Merged before the Mac ran it,** at the maintainer's call: the Mac's runs are owed (Now,
  above), and test-unsupported fails there until its 8.7.1 blob row is added.
- **Learned:**
  - a rule that closes one route reads as closing them all: rule (j) kept `(curl)` from
    importing the hatch, and the records said `(curl)` could not export it, until the review
    re-exported the procedure from `(curl private transfer)` under another name;
  - a check of an order held by one element cannot see the order: test-check-nothreads
    sorted per directory and passed until a second public library arrived (`traps.md`);
  - a source reading is a hypothesis: the twin review's reading of `RESUME_FROM` in 8.20.0's
    source was wrong, and the probe measured 43 there;
  - counts went into the records from memory again, "six libcurls" for five, and README
    overclaimed what `VERBOSE` writes and what `/dev/stdin` reads, each caught on a reread.

### 2026-10-27 — M4 slice 3: the environment (PR #27, `9c8fdb0`)

- **Measured first** ([`research/m4/slice3/`](research/m4/slice3/)), through a C probe
  with chez-curl's TLS settings, on seven lanes: Guix's 8.20.0 in the container, and in
  Docker 7.85.0, Ubuntu's 8.5.0 with OpenSSL and with GnuTLS, 8.23.0, and Guix's 8.20.0
  and 8.6.0 loaded from the store beside Ubuntu's libc. Guix's patch reads the variables
  at `curl_global_init` alone, an empty one as unset; Guix's 8.6.0 lets a CA file win;
  GnuTLS takes `pkcs11:` in all sixteen ASCII cases, a file of that name there or not; an
  `https://` proxy is verified against the system store whatever the request says; and a
  Guix libcurl loaded outside Guix still overrides, so its own mapped file decides, not
  libc's world (the plan, §6.1; ADR-0024, amended).
- **Decided by the maintainer, 2026-10-26:** Guix's 8.6.0 stays taken to override, since
  no lane runs it; and, after the review, a libcurl is Guix's when its file is under
  `/gnu/store/` or holds the patch's literal `SSL_CERT_FILE`, which both Guix builds hold
  and six stock builds do not (ADR-0024, amended).
- **Built:** the native layer records the libcurl's mapped file, whether it holds the
  patch's literal, and the two variables, at the load; a submit refuses a CA file,
  verification on, on a Guix libcurl with either set, naming each, by a pure rule held on
  every lane; `pkcs11:` refused in any ASCII case, at the request and at submit; the
  `proxy` key, `environment` or `#f`, `PROXY` owned with four twins; the origin routes an
  absolute-form target, so its http face stands in for a proxy; README.org names what a
  transfer reads.
- **The slice's review** (Opus, read-only) found no blocker and two majors, each proved
  in a copy of the tree. A native that read the variables again at each submit passed
  every lane but the Guix container: the pin's child printed native's record before
  changing the environment, and now prints it after. And a copy of Guix's 8.20.0 loaded
  from outside the store replaced the CA file unrefused: the key above. Its fourteen
  minors were answered, the records' overclaims among them: "every ASCII case" rested on
  six of sixteen, now all measured, and two probes' findings had been run together.
- **Checks:** on the final tree, in the container, `make test` and `make test-memory` 25
  of 25; in Docker, the main (8.5.0), gnutls, floor (7.85.0) and current (8.23.0) lanes 25
  of 25 each, and the memory lane 25 of 25 with `check-memory-gate` 33 of 33, after each
  round of fixes. The [mutation log](environment-mutation-log.md): 54 mutants over five
  sweeps, 53 failing a named check, the reviews' gaps among them, and one equivalent.
- **Two subagents:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | adversarial review | Opus | 289k | 21 min |
  | review of the Mac's follow-up | Opus | 285k | 21 min |
- **The Mac ran the PR, 2026-10-27:** the plan's proxy probe answered as on Linux; the
  environment's sets showed Apple's 8.7.1 ignoring `SSL_CERT_FILE` and reading every
  `pkcs11:` path as a file. Two findings followed, each measured and then decided by the
  maintainer:
  - Apple's 8.7.1 puts LibreSSL in use at its init, not SecureTransport, as ADR-0018 had
    read before the init; its keychain fallback undid a CA file for `https://example.com/`,
    through chez-curl too, where SecureTransport kept it. A submit now refuses a CA file
    there, and make runs the suites with `CURL_SSL_BACKEND=secure-transport` on macOS
    (ADR-0024 and ADR-0018, amended 2026-10-27);
  - `make test` failed slice 1's request-size check, its first Mac run: upstream 8.7.0 and
    8.7.1 count 0 for every transfer, 8.6.0 and 8.8.0 do not. A transfer that ran on them
    now carries `#f` (ADR-0022, amended 2026-10-27).
- **A second review** (Opus, read-only) of that work found one blocker: test-request's
  connect-timeout row still expected 0 where 8.7.1 now answers `#f`, which the Mac would
  have failed; test-engine's stalled rows had the same, on Linux alone. Its majors: curl
  names SecureTransport `secure-transport`, and `securetransport` reached it only by the
  fallback an unknown name takes; and three mutants passed every Linux lane, a backend read
  before the init, one never read, and `finish-transfer` reading libcurl's count past
  `ran-request-size`. A MultiSSL decoy, a check of the backend on every lane, and a
  source check now fail each. Its minors were answered: the keychain rule now keys on
  Apple's own libcurl, and refuses where the backend cannot be read; `backend-in-use`
  strips parenthesised groups, so a version with spaces stays whole; the records cite
  curl's own release notes for 8.8.0's fix.
- **The Mac's third run, 2026-10-27:** `make test` 25 of 25, its TLS suites on
  SecureTransport for the first time. `secure-transport` reached SecureTransport by name,
  and `securetransport` and a name no backend has by curl's fallback. With
  `OPENSSL_X509_TEA_DISABLE=1`, LibreSSL kept the CA file the only anchor: Apple's keychain
  fallback is what undid it. **Decided by the maintainer:** that variable is carried past
  slice 3, its timing measured first; the refusal stays, erring toward refusing (ADR-0024,
  amended 2026-10-27).
- **The Mac's Node did not exit when its FIFO stdin closed,** in every slice 3 run, four
  times; the runners' watchdogs ended it 5 s on. Its cause is still unmeasured.
- **Learned:**
  - facts went into code and records from memory again: `securetransport` for curl's
    `secure-transport`, "eleven" 8.6.0 builds for ten, and the host's 7.81.0 libcurls called
    Ubuntu's 8.5.0, each caught later by a review or a reread;
  - a fix to one failing check of a value whose meaning changed left its siblings: the
    request size's other 0 expectations stood until the second review found them;
  - slice 1's version-sensitive check never ran on the Mac until this slice, so the 8.7.x
    request size surfaced two slices late, and changed slice 1's public answer;
  - mutation sweeps found kills resting on one lane, the Guix container's and the Mac's, and
    shaped the design: a pure rule every lane runs, and a thin reading the suite holds as
    source.

### 2026-10-26 — M4 slice 2: the asynchronous API (PR #26, `b88f778`)

- **Measured first** ([`research/m4/slice2/`](research/m4/slice2/)), on a prototype of the
  take and the append, in the container (8.20.0) and in Docker `ubuntu:24.04` (8.5.0,
  Valgrind 3.22): where a SIGINT to the process lands, 160 of 160 on the main thread, no
  thread blocking any signal; a take's delay from completion, 0 to 9.6 ms, Valgrind or not;
  and an interrupt handler that escapes as a take's critical section ends, which loses the
  notice and keeps the outcome (the plan, §5.1; ADR-0021, amended).
- **Decided by the maintainer, 2026-10-26:** the engine's thread leaves its signal mask
  alone. The Mac ran the SIGINT probe on the PR: 40 of 40 on the main thread, so the decision
  stands (ADR-0012, amended).
- **Built:** `(curl)` exports the engine, `curl-submit` with an optional mailbox and
  callback, the token with `curl-token-wait`, and the mailbox's take and delivery, with
  `&curl-engine-error`; a wait's last sleep stops at its bound; `test-mailbox`, 25 checks,
  the escape planted in a child as the measurement planted it, through a private seam that
  holds the mailbox's mutex.
- **The slice's review** (Opus, read-only) found no blocker. Its major: every wait in the
  suite was timed only where it ran out, and a wait that slept out its whole bound after one
  empty read passed all 24 checks, which it ran in a copy. A take, a delivery and a token's
  wait now each return once a 300 ms transfer ends. Its eight minors were answered.
- **Checks:** in the container, `make test` 25 of 25 and `test-mailbox` under Valgrind;
  before the review's fixes, `make test-memory` 25 of 25. In Docker, the main, gnutls, floor
  and current lanes 25 of 25 each, and the memory lane 25 of 25 with `check-memory-gate` 33 of
  33, before and after the fixes. The [mutation log](mailbox-mutation-log.md): 25 mutants, 24
  failing a named check, and a wait's read after its bound, with a cancel's append, left
  unchecked, each for its reason.
- **One subagent:**

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | adversarial review | Opus | 287k | 17 min |
- **The Mac's runner hung** after its 40 of 40, waiting with no bound for the origin, whose
  FIFO stdin had closed. The wait now has one; why the origin did not exit is unmeasured.
- **Learned:**
  - a belief went into a record before its measurement, as in slice 1: a draft of ADR-0012
    said Chez's threads block no signal, from belief, until the masks were read from
    `/proc`, before the merge;
  - a probe and a check were built from arithmetic: the delay probe paused in multiples of
    the period it measured, and the clamp check rested on a computed read time, so it passed
    either way. The numbers and the sweep caught both, after the fact (`traps.md`);
  - the mutants shared the author's blind spots: none timed a wait that receives its token,
    and the review's one oversleep mutant passed every check;
  - three listed traps were broken again: a top-level raise that killed the suite, a mutex
    held outside a critical section in the escape child, and an unbounded wait in the Mac's
    runner.

### 2026-10-26 — M4 slice 1: the public request, its body and the classes (PR #25, `7629a91`)

- **Measured first** ([`research/m4/slice1/`](research/m4/slice1/)), on 7.85.0, Ubuntu's
  8.5.0 with OpenSSL and with GnuTLS, Guix's 8.20.0 and 8.23.0: what each method's body
  sends, byte for byte; what takes libcurl's own `Content-Type` and `Expect` away; that the
  connect timeout ends a TLS handshake the server never answers; the codes the scenarios
  reach; the timings; and the options tables (the plan, §4.1).
- **Decided by the maintainer, 2026-10-26:** a failed transfer carries its request size,
  `CURLINFO_REQUEST_SIZE`, not its timings, which on a failure move with the version
  (ADR-0022, amended).
- **Built:** `make-curl-request` and `curl-request-with` from a property list, and the
  response with its timings, exported from `(curl)` with every condition a caller can meet
  and the six classes (ADR-0022, ADR-0023, amended); bodies for `post`, `put`, `patch` and
  `delete`, an empty one a block of one byte, never NULL; `Content-Type:` and `Expect:`
  beside a body; the connect timeout; `FOLLOWLOCATION` owned, with a private `follow` field
  for the redirect tests; the owned options and their twins, read from the options tables,
  `PORT`, `REQUEST_TARGET` and the 23 proxy TLS options among them (ADR-0009, amended);
  every classed code a constant, 100 and 101 gated.
- **The slice's review** (Opus, read-only) predicted, from libcurl's source, the one
  failure the `current` lane then showed: the request size sums every attempt, and 8.23.0
  resends a head after a dead reused connection, 150 for 75. Each request-size check now
  runs on an engine of its own (ADR-0022, amended). It also found `CRLF` and `HEADER`
  unowned, now owned, and ten minors, each answered in the code or the records.
- **Checks:** in the container, `make test` and `make test-memory` 24 of 24; in Docker, the
  main (8.5.0), gnutls, floor (7.85.0) and current (8.23.0) lanes 24 of 24 each, and the
  memory lane 24 of 24 with `check-memory-gate` 33 of 33, after the connect timeout's
  bound was widened for Valgrind, which took 990 ms there; the
  [mutation log](request-mutation-log.md), 38 mutants, each failing a named check.
- **Two subagents, both Opus:**

  | Agent | Tokens | Time |
  |---|---|---|
  | the transfer and engine suites moved to the request, in a tree copy | 339k | 20 min |
  | adversarial review | 396k | 23 min |
- **Learned:**
  - a measurement holds under the conditions it ran in: the request size came from a fresh
    handle per transfer, and the suites pool connections, so a value asserted from it failed
    on 8.23.0 (`traps.md`);
  - a timing bound from the review was taken without asking what the memory lane measures,
    and failed there at 990 ms;
  - the mutation runner reported `done` after 5 of 27, its list eaten by `guix-env`'s stdin
    (`traps.md`);
  - three of the records' statements, the empty body's reason, "copied twice" and the
    refusals' order, came from the intent, not the code; the review caught each.

### 2026-10-26 — the M4 plan, revised after its review (PR #24, `73a536c`)

- **An adversarial review of the plan,** Opus, read-only: 420k tokens, 103 tool calls, about 30
  minutes. One blocker, thirteen majors, ten minors, each answered in the plan and its records,
  amended "after the plan's review":
  - **the blocker:** a take that escapes loses a notice, never an outcome (ADR-0021, amended);
  - **redirects:** through a 301, 302 or 303 libcurl resends a custom method without its body;
    `FOLLOWLOCATION` is owned and left off (ADR-0023, amended);
  - **the classes** described in curl's words, 18 with 52, 55 and 56, the redirects class
    dropped (ADR-0022, amended);
  - **Guix's override** keyed by the store path (ADR-0024, amended).
- **Decided by the maintainer:** a proxy's TLS stays libcurl's verified default until M7, and
  every proxy TLS option is owned (ADR-0024 and ADR-0009, amended).
- **Checked:** I read its cited lines and reran its redirect probe in the container, which
  matched its log line for line; the probe is kept in
  [`research/m4/redirect/`](research/m4/redirect/).
- **Checks:** docs only. `test-collect-safe`, 120 of 120.
- **Learned:** the plan merged before its review, so two PRs carried one plan; a claim that a
  condition was raised nowhere came from a search cut short by `head`.

### 2026-10-26 — the M4 plan, and the four records it rests on (PR #23, `d9bbb56`)

- **The [M4 plan](2026-10-26-m4-plan.md):** M4 makes the low level public, in four slices: the
  request, its body and the classes; the asynchronous API; the environment; the hatch.
- **Decided by the maintainer,** each the recommended option:
  - completions reach callers through a mailbox the caller drains
    ([ADR-0021](decisions/0021-completions-through-a-mailbox.md), new; ADR-0012 amended);
  - libcurl's codes are classed as condition types, the class following the code
    ([ADR-0022](decisions/0022-codes-classed-as-condition-types.md), new);
  - the public request is made from a property list, after chez-cmark-gfm's options, and
    carries a whole body ([ADR-0023](decisions/0023-the-public-request.md), new);
  - the environment: proxy variables honoured, with a field to turn them off; a CA-file request
    refused where Guix's override would replace it; `SSLKEYLOGFILE` and `OPENSSL_CONF`
    documented; a `pkcs11:` CA path refused
    ([ADR-0024](decisions/0024-what-a-transfer-reads-from-its-environment.md), new; ADR-0018
    amended).
- **Measured first:** the proxy variables on five Linux libcurls, all alike
  ([research](research/m4/proxy/)); a refused CONNECT, 56 on 7.85.0 and 8.5.0 and 7 from
  8.20.0; and the codes the floor's and 8.23.0's headers name.
- **Also:** PR #22's close-out; M4's rules in global-constraints; the brief's status line.
- **Checks:** docs only. `test-collect-safe`, which quotes the records, 120 of 120, with
  `check-suites`, `check-seam` and `check-floors`.
- **No subagents.** The plan's review came after the merge, at the maintainer's request, and
  its revisions are on the next branch.

### 2026-10-26 — the `current` lane moves to curl 8.23.0, and M3 is done (PR #22, `907d524`)

- **The `current` lane builds curl 8.23.0,** the newest release, as ADR-0020 owed (amended
  2026-10-26). `build-curl.sh --current` pins it and its sum, its configure line read again
  against 8.23.0's `./configure --help`, and `test-check-floors` holds the version. The
  container keeps 8.20.0's rows running.
- **`test-engine`'s hang there was the suite's.** "Two caller threads awaiting together" let a
  raise kill both threads, and waited for them with no bound. Each thread's raise is now its
  answer, and the wait polls under a bound: on 8.23.0 the check failed by name, 55 on both
  threads, instead of hanging. `test-curl-testing`'s capture threads had the same class, which
  the review found: they now guard their whole bodies, and its wait is bounded.
- **Why 55: 8.23.0 reuses, without checking it, a connection that went back to its pool under
  1 s before, however old** (`lib/conncache.c`). The raw face closes each drip's connection
  unannounced. With six such connections back in the pool, the next transfer retries on each
  dead one and gives up, "Connection died, tried 5 times before giving up". Measured with a
  probe, 2 runs of 2: five pass, six and eight fail, and a 1.1 s pause passes; 8.20.0 always
  passes.
- **Decided by the maintainer** (ADR-0020, amended 2026-10-26):
  - 8.23.0 replaces 8.20.0 in the lane;
  - checks that run drips together each get an engine of their own, and `test-engine` pins the
    reuse by version, `reuse-verdicts`: on 8.23.0, 55 and its error buffer's text; an answer
    on 7.85.0, 8.5.0, 8.7.1 and 8.20.0. The check asserts the eight drips were live together.
- **The rows:** `test-drift`, `test-url` (two verdicts moved: 25 and 21, where 8.20.0 gave 3),
  `test-transfer`, `test-variadic`, and `test-engine`'s stall and reuse rows. The NUL-in-header
  text 8.23.0 capitalised is a version row's answer now: `known-transfer-verdicts.sexp` gains a
  second kind of case, `error-text`.
- **Checks,** on the final tree unless said:
  - in the container: `make test` 23/23 (2,393 checks), `test-memory` 23/23, `check-variadic`
    29/29, `check-test-fails` 11/11, `check-suites`, `check-seam`, `check-floors`,
    `check-help`, `check-dev` and `check-clean`; `check-memory-gate` 39/39 before the review's
    fixes, which touched none of its inputs;
  - in Docker: the `current` job's step, 23/23 on 8.23.0 as the real script built it; main
    23/23 with `check-variadic` 29/29; memory, `check-memory-gate` 33/33 and `test-memory`
    23/23. Gnutls and the floor passed 23/23 before the review's fixes, and `test-engine` after
    them, with vanilla 8.20.0 and Ubuntu's 8.5.0;
  - the measurements and the review's probe are kept in [`research/reuse/`](research/reuse/).
- **The [mutation log](curl-8.23-mutation-log.md):** 20 mutants, then 11 after the review. Two
  pass, by design, each recorded with why: the two-thread check's own engine, which guards
  against a later check, and the control for the overlap assertion.
- **One subagent:** the read-only adversarial review, Opus, 297k tokens, 24 minutes. It found
  the 1 s rule stated wrong, a pin that needed its drips to overlap with nothing holding that,
  55 pinned without its text, the hang's class in `test-curl-testing`, an answer shape not held
  whole, and stale records. Each is fixed (ADR-0020, amended, "After the slice's review").
- **The Mac's run, 2026-10-26,** on the maintainer's M1, on the slice's branch (Homebrew's Chez
  10.4.1, Apple's libcurl 8.7.1):
  - `make test`: 21 of 23, the two failures the rows it printed, then added: `("8.7.1" 0)` for
    `minus-one-rows` and `("8.7.1" (response 200 "abcd"))` for `reuse-verdicts`.
    `test-transfer-tls` passed all 55 checks on SecureTransport, its first run there (ADR-0018,
    amended 2026-10-26), so M2 is done too; and `test-transfer` its 8.7.1 row with the
    `error-text` case;
  - the stall probe: the stand-in reaches Apple's resolver through `DYLD_INSERT_LIBRARIES`,
    8.7.1 stalls as 8.5.0 does, and `QUICK_EXIT` ends it (ADR-0019, amended 2026-10-26, which
    leaves running the checks on macOS to the maintainer); 8.7.1 answers no long multi option
    by its value, and `MAX_TOTAL_CONNECTIONS` 1 serialises two drips there (ADR-0001, amended
    2026-10-26);
  - `make check-variadic` at `27c12ca`: all 29 steps ok on `tarm64osx`, so its multi mutant
    failed `test-variadic` by name through `curl-multi-setopt-long` (ADR-0001, amended
    2026-10-26).
- **So M3 is done** (M3 plan, §7): slice 3 is merged, and the Mac has run both.
- **Carried:** whether the engine's thread blocks SIGINT; the 1,014 ms timeout; the stall checks
  on macOS; a curl bug report on 8.23.0's reuse, offered; CI has still never run.

### 2026-10-26 — M3 slice 3: stalled lookups, and a CI lane on curl 8.20.0 (PR #21, `874b3ae`)

- **A stalled name lookup no longer stalls the engine** where libcurl knows the options
  (ADR-0019, amended four times):
  - **transfer:** `QUICK_EXIT` at 1 with the pins, computed as data by `pinned-settings`,
    counted once libcurl takes it, and owned (ADR-0009, amended);
  - **engine:** `CURLMOPT_QUICK_EXIT` at 1 on each multi handle; `CURLM_UNKNOWN_OPTION`
    taken, any other answer refuses the engine. Private switches leave either out, or plant
    the answer, for the controls;
  - **native and constants:** `curl_multi_setopt` for a long, through `bind-variadic`; the
    newer constant checked behind a version gate with a presence probe.
- **The stall checks,** in `test-engine` on Linux: a stand-in `getaddrinfo`, compiled and
  preloaded, and a child judged against its log, with a row of verdicts per libcurl and a
  control per setting. The floor keeps its stall, the recorded limit.
- **The variadic checks:** libcurl 7.85.0 and 8.5.0 answer no long multi option by its value,
  so `test-variadic` watches `curl_multi_setopt` by behaviour, two drips serialised at
  `MAX_TOTAL_CONNECTIONS` 1, judged by their gap; `check-variadic` gained its sixth mutant,
  29 steps (ADR-0001, amended).
- **Decided by the maintainer:** the stall checks on Linux alone, with a probe for the Mac;
  the behavioural check for `curl_multi_setopt`; and a CI lane on vanilla 8.20.0, built by
  `build-curl.sh --current` (ADR-0020, new), with 8.23.0 left to a slice of its own.
- **Checks:** in the container, `make test` 23/23, `test-memory` 23/23, `check-variadic`
  29/29, `check-memory-gate` 39/39 and the other checks; in Docker, the main, gnutls, floor
  and memory lanes, each 23/23, and the `current` job's step, 23/23 on the real script's
  build.
- **The [mutation log](stall-mutation-log.md):** my sweep of 24 mutants, three of which passed
  until their gaps were closed, the review's seven, the constants agent's 18 and the variadic
  agent's 13, with five of `check-variadic`'s own; and four for the lane.
- **Three subagents, all Opus:**

  | Agent | Tokens | Time |
  |---|---|---|
  | constants version gate, in a tree copy | 219k | 14 min |
  | variadic checks, in a tree copy | 281k | 25 min |
  | adversarial review | 365k | 32 min |

  The review found the engine's refusal path held by nothing, two stops never judged, a
  bound that failed under Valgrind, 8.20.0's leftover resolver threads, and no CI lane on
  8.20.0, which led to the lane.
- **Carried:** the Mac's run; whether the engine's thread blocks SIGINT; the 1,014 ms
  timeout, unexplained; curl 8.23.0, with `test-engine`'s hang there; CI has never run.

### 2026-10-25 — M3 slice 2: the engine (PR #20, `bc53947`)

- **`(curl private engine)`:** one Chez thread per engine, which owns a multi handle and a slot
  block, and runs the transfers other threads submit. Submit, cancel and stop are messages,
  queued under the engine's mutex, then `curl_multi_wakeup`. The loop has six steps. A raise
  inside it fails the engine, which completes every token. Faults can be planted, as data, at
  eight steps.
- **native** records each handle's thread, and every exported procedure that takes one checks
  it, raising `&curl-wrong-thread`. The multi interface is bound, the four calls that can block
  through `bind-blocking`. `curl_easy_perform` is gone, and with it the `curl_easy_cleanup`
  wait spike E1 found.
- **transfer:** a submit takes a checked plan on the caller's thread, and the engine's thread
  starts, finishes and frees the transfer. The callable logs each chunk, and a request's fault
  is data. `test-transfer` and `test-transfer-tls` run every scenario through an engine;
  `transfer-escapes` retired.
- **Decided by the maintainer, twice, on the waits:** first, waits whose mutex a critical
  `dynamic-wind` held. The slice's review hung that design with four caller threads within
  1 s. Then polling waits, which hold no mutex while they sleep (ADR-0013, amended 2026-10-25,
  twice).
- **Found, and recorded:**
  - a wait inside a critical section stalls every other thread's collection;
  - a program runs the load before its first line, so the plan's load check could not fail,
    and was dropped (ADR-0002, amended);
  - a slot block made per call raced the counts, so the engine holds one (ADR-0014, amended);
  - a wait with interrupts off deadlocks, so the engine refuses one.
- **Measured first** (plan, §5.1): the thread check costs 43 ns; under the gate's Valgrind a
  polling engine leaves other threads their turn; on the four Linux libcurls,
  `curl_multi_info_read` reads no message for a removed handle.
- **Checks:** in the container, `make test` 23/23 (2,333 checks), `test-memory` 23/23,
  `check-test-fails`, `check-variadic`, `check-memory-gate`, `check-dev` and `check-clean`; in
  Docker, the main, gnutls, floor (7.85.0, Node 20.10.0) and memory lanes; `test-engine` 5
  runs of 5.
- **The [mutation log](engine-mutation-log.md):** two sweeps, the second of 35 mutants, each
  failing a named check, and the conversion agent's 23.
- **Three subagents, all Opus:**
  - the conversion of the transfer suites, 491k tokens, 43 minutes. It found the slot race;
  - the adversarial review, 316k, 35 minutes. It found the deadlock;
  - a scoped review of polling waits, 274k, 23 minutes. It found numbers no check held, and
    the deadlock a wait with interrupts off makes.
- **Carried into slice 3:** stalled lookups and the two `QUICK_EXIT` options; whether the
  engine's thread blocks SIGINT; the Mac's run; CI has never run.

### 2026-10-25 — M3 slice 1: spike E1, and a harness safe for threads (PR #19, `8c9c427`)

- **[Spike E1](research/e1/findings.md)** reran the plan's measurements from programs
  committed under `research/e1/`, twice on each of the four Linux libcurls, and on Guix's
  8.20.0 from the store for the stalled lookups. A read-only Opus review sent three sets back
  for two more runs, with cases the first runs missed. The plan's findings held, but it had
  worded three too broadly: the collection stall, Ctrl-C on another thread, and the load race.
- **[ADR-0013](decisions/0013-collect-safe-blocking-calls.md) is accepted.**
  `curl_multi_perform`, `curl_multi_remove_handle` and `curl_multi_cleanup` can block.
  `curl_multi_init`, `curl_multi_add_handle`, `curl_multi_wakeup`, `curl_multi_info_read`,
  and `curl_easy_cleanup` of a handle removed from our multi handle, stay plain. One callable
  may serve a `__collect_safe` call and a plain one.
- **New in E1:**
  - a plain wait holds a collection until the waiting thread's next event check, every 1,000
    ticks, about every 500 polls: a lone collection waited 51 to 466 polls, by when it was
    asked, and collections close together nearly all of it, 459;
  - a plain write callable inside a `__collect_safe` perform crashed Chez in 8 invocations of
    8, so the delivery runs can tell a pairing that fails;
  - a SIGINT sent to a thread other than the main one is dropped, and ends that thread's
    `sleep` or `curl_multi_poll` early, but not its `condition-wait`;
  - the engine's own load race raised "involving invocation" 80 times of 80;
  - on 8.20.0, `curl_easy_cleanup` after `curl_easy_perform` waited 9 s during a stalled
    lookup. The maintainer chose on 2026-10-25 to leave it for slice 2's deletion.
- **`capture-command` is safe for threads.** Each capture writes into a directory of its own,
  which Chez's `mkdir` makes, mode 700, refusing a taken name, and its counter is under a
  mutex. Seven mutants each fail a named row. The old counter's race never showed, so the
  concurrency row's red runs come from mutants alone.
- **Checks:** in the container, `make test` 22/22 (2,221 checks), `check-suites`, `check-seam`
  (14 libraries), `check-help`, `check-test-fails` 11/11 and `test-memory` 22/22; E1's lanes
  in Docker.
- **One subagent:** the read-only adversarial review, Opus, 249k tokens, about 17 minutes. Its
  finds, all fixed: six crashes reported as eight, three findings worded too broadly, a
  stale attribution of the load race, and the M2 gap above, which it found and I measured.
- **Carried into slice 2:** the collection test asks for collections back to back; a Ctrl-C
  child captures nothing while `system` waits; the multi rows' `bind-blocking`; whether the
  engine thread blocks SIGINT; and deleting M2's path closes the `curl_easy_cleanup` gap.

### 2026-10-24 — the M3 plan, and a stalled lookup that must not stall the engine (PR #18, `bf9cae1`)

- **The [M3 plan](2026-10-24-m3-plan.md):** the engine, in three slices: spike E1 and a
  harness safe for threads, then the engine, then stalled lookups. M3 adds nothing public,
  and M2's blocking path retires.
- **Measured before planning** (plan, §2), from scratch programs:
  - a plain wait stalls other threads' collections hundreds of times its length, through
    Chez's event counter;
  - wakeups are race-free for a queue;
  - a `__collect_safe` callable is safe from a plain call;
  - only the main thread gets Ctrl-C;
  - two threads' first references to the library race;
  - a stalled name lookup blocks teardown, and a timeout, for 9 to 10 s.
- **Decided by the maintainer:**
  - `QUICK_EXIT` where libcurl knows it ([ADR-0019](decisions/0019-a-stalled-lookup-does-not-stall-the-engine.md),
    new). `CURLMOPT_QUICK_EXIT` on the multi handle was measured after the question, and
    follows its answer;
  - the caller checks the URL, and the engine parses it again (ADR-0008, amended);
  - an engine loads libcurl before its thread starts (ADR-0002, amended);
  - stop cancels what is in flight, then joins (ADR-0012, amended).
- **ADR-0009 and ADR-0013 amended:** `QUICK_EXIT` is owned, and `curl_multi_perform` can block.
- **No subagents.**

### 2026-10-24 — M2 slice 3: the blocking request over TLS (PR #17, `c14419f`)

- **The request gains two TLS fields** ([ADR-0018](decisions/0018-ca-file-is-the-only-anchor.md)):
  a CA file, or `#f` for the system store, and whether to verify.
  - **A CA file is the only trust anchor.** It sets `CAINFO` and clears `CAPATH`, and a
    `CURLE_NOT_BUILT_IN` answer to the clear is accepted.
  - **Every transfer sets `SSL_VERIFYPEER` and `SSL_VERIFYHOST`:** 1 and 2, or both 0.
  - **The settings are data.** `tls-settings` computes them, `set-tls-options!` applies
    exactly that list, and `test-transfer-tls` holds them whole. No lane's system store
    trusts the run CA, so no transfer could show `CAPATH` left set.
  - **A CA file's path holding U+0000 is refused** as `&curl-request-error`, `embedded-nul`,
    when the request is made and again on perform's copy.
- **Measured first, on four Linux libcurls** (M2 plan, §6.1):
  - **Ubuntu's 8.5.0 trusts its default `CAPATH` beside `CAINFO`,** with either backend.
    With the run CA in a throwaway container's store, a CA file naming the other CA passed;
  - **Guix's 8.20.0 writes `SSL_CERT_FILE` and `SSL_CERT_DIR` over `CAINFO` and `CAPATH`**
    when a transfer starts. The review found that Guix's 8.6.0 lets the request win.
- **Decided by the maintainer:**
  - the CA file is exclusive;
  - `CAINFO_BLOB` and `SSL_OPTIONS` are its twins (ADR-0009, amended);
  - Guix's override is pinned by a test, by world and version, and its policy is M4's;
  - the memory gate's Guix count is our suppression's own blocks, read from Valgrind's
    `used_suppression` line (ADR-0014, amended). An HTTPS handshake on GnuTLS uses
    Valgrind's own `dtv-addr-tail`.
- **`test-transfer-tls`, 53 checks,** and its child, `transfer-tls-env`. They cover:
  - the faces, `h2`, verification off, the system-store control, other-CA, missing and
    directory paths;
  - a CR/LF path and a UTF-8 path;
  - the refusals, a change after the request was made, and a 300-transfer race;
  - the settings held whole, and the Guix pin.
- **CI gains a `gnutls` job,** loading Ubuntu's `libcurl-gnutls.so.4`. `known-libcurls.sexp`
  gains its row, and `debian-prereqs.txt` gains `libcurl3t64-gnutls`.
- **Checks:**
  - in the container: `make test` 22/22, 2212 checks, `check-test-fails` 11/11,
    `check-suites`, `check-seam` (14 libraries), `check-memory-gate` 39 cases and
    `test-memory` 22/22;
  - in Docker: the floor, `gnutls`, main and memory lanes, each with `test-transfer-tls` at
    53.
- **Built with subagents,** three runs, about 776k tokens, all Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | builder | 392k | 34 min |
  | fix round | about 46k | 11 min |
  | adversarial review | 338k | 24 min |

  - **The review's main find was my brief's.** It held `set-tls-options!` whole, but not
    `set-option!` beneath it. So a mutant that skipped the `CAPATH` clear passed `make test`.
    In Docker, with the run CA in Ubuntu's store, that mutant trusted the other CA's file.
    The fix holds `set-option!` whole, and both of the review's passing mutants now fail.
  - **The review also measured** `SSLKEYLOGFILE`, `OPENSSL_CONF` and GnuTLS's `pkcs11:` CA
    files, which ADR-0018 hands to M4.
- **Evidence:** the builder's 39 mutants each failed a named test, in scratch under
  `build/verify/m2s3/`. Unlike earlier slices, no mutation log was committed.
- **Carried forward:**
  - the Mac's run on SecureTransport, owed before M2 is done;
  - a CI step that installs the run CA, to show the `CAPATH` clear by behaviour, offered
    and not yet decided;
  - CI has still never run.

### 2026-10-24 — M2 slice 2: the blocking plaintext transfer (PR #16, `6600dfb`)

- **`(curl private transfer)`: one blocking request, on the calling thread.**
  - `curl_easy_perform` is bound through `bind-blocking`, `__collect_safe`. The one write
    callable, `write-body`, is locked, and keyed by an integer through `WRITEDATA`.
  - The request holds a URL, a method (`get` or `head`), headers, a user agent, a timeout,
    a body limit and a test hook. It is checked when made, and again at perform, on a
    private snapshot, which is what is sent.
  - The response holds the status, the HTTP version, the effective URL, every header of the
    last request, and the body.
  - Options are named, typed by the loaded library, and each `CURLOT` type is held to its
    setopt binding. The pins are set first, from one table.
- **Decided by the maintainer:**
  - header strings are Latin-1, both ways (ADR-0001);
  - the test seam, `perform-transfer-with`, is held to ADR-0009's rules, narrowed: long,
    values and `off_t` options alone, by id, twins refused (ADR-0009);
  - an escape from perform is allowed and counted. A critical section around perform was
    measured and reversed: it deferred collections and Ctrl-C (ADR-0013).
- **Seven request refusals,** each a `&curl-request-error`: `not-a-token`, `embedded-nul`,
  `line-break`, `not-latin-1`, `surrounding-whitespace`, `duplicates-field` and
  `framing-header`.
- **`test-transfer`** asserts each plaintext scenario whole. It has shared answers, and rows
  for 7.85.0, 8.5.0, 8.7.1 and 8.20.0 for the five that vary. `transfer-escapes`, a child,
  runs the asynchronous escapes under a bound.
- **The Mac, 2026-10-24:** `make test` passed with its 8.7.1 row, and `make check-variadic`
  passed all 25 steps on `tarm64osx`. On each mutant, `test-transfer` failed:

  | Mutant | `test-transfer` on arm64 |
  |---|---|
  | the template's annotation removed | 104 tests, by name |
  | setopt `long` | timed out at 180 s, exit 124 |
  | setopt pointer | 104 tests, by name |
  | setopt `off_t` | 6 tests, by name |
  | getinfo | 50 tests, by name |

  So each setopt binding is observed in a real transfer on Apple arm64 (ADR-0001).
- **Checks:**
  - in the container: `make test` 21/21, `check-test-fails` 11/11, `check-suites`,
    `check-seam` (14 libraries), `test-memory` 21/21 and `check-variadic`, 25 steps;
  - in Docker: the floor lane (7.85.0, Node 20.10.0) and the main lane (8.5.0, OpenSSL),
    and `test-transfer` on 8.5.0 with GnuTLS.
- **Built with subagents,** eight runs in all, about 3.28M tokens, all Opus:

  | Agent | Tokens | Time |
  |---|---|---|
  | builder | 639k | 49 min |
  | fix round 1, by SendMessage | 869k | 86 min |
  | fix round 2 | 210k | about 2 h 16 min |
  | fix round 3 | 327k | 21 min |
  | socket and child-bound fix | 378k | 32 min |
  | adversarial review | 311k | 20 min |
  | scoped review of round 1 | 273k | 21 min |
  | scoped review of round 2 | 273k | 43 min |

  Each review found a sibling of what the last fix closed: the hook's escape, then the
  engine's; the pins removed, then rewritten; User-Agent duplicated, then Host. The floor
  lane caught what the container could not: 7.85.0 leaks about three sockets per abandoned
  handle, and 8.20.0 one.
- **Evidence:** the [transfer mutation log](transfer-mutation-log.md), 99 mutations, each
  caught by a named test, across the build and three fix rounds.
- **Carried forward:**
  - the `long` mutant fails on arm64 only as a hang, which names no test. Running the stall
    tests in a bounded child would make it a named failure;
  - the proxy policy is M4's;
  - CI has still never run.

### 2026-10-23 — M2 slice 1: the counters, checked copies and libcurl's URL API (PR #13, `ed217dc`)

- **The counters are the leak gate.**
  - `(curl private counters)` counts each kind of native object, per process, behind a
    mutex, with no reset.
  - `suite-exit-status` fails a suite whose counts are not all zero.
  - Each child that reaches native prints its counts, and its suite asserts them zero.
  - `check-test-fails` plants a leak.
- **`(curl private memory)` alone calls `foreign-alloc` and `foreign-free`.** Each block is
  counted, and freeing a dead one raises before `foreign-free`.
- **The checked copies.** `memcpy` is bound both ways and not exported, and bounds are
  asserted first. Chez's `u8*` takes no offset, so a copy at an offset bounces through a
  fresh bytevector.
- **C strings.** Strings reach libcurl as counted, NUL-terminated UTF-8 copies, and a NUL
  inside one is refused.
- **`(curl private url)`.**
  - It provides normalize, resolve, a parsed handle for one call, and the http/https check.
    Each refusal raises `&curl-url-error`.
  - `test-url` holds 70 cases: 60 shared answers, and rows for 7.85.0, 8.5.0 and 8.20.0 for
    the 10 that vary (ADR-0008).
  - The scheme check is held against every protocol the libcurl lists.
- **The checks carried from M0:**
  - each binding is held to a prototype row in the header's own spelling, by
    `_Static_assert(_Generic(...))` with no link, its tables written out in the suite;
  - `curlot-types` is complete;
  - a whole layout's size is checked.
- **Checks:**
  - in the container: `make test` 20/20, `check-test-fails` 11/11, `check-suites`,
    `check-seam` (13 libraries), and `test-memory` 20/20;
  - Docker stand-ins for CI's main, floor (7.85.0, Node 20.10.0), memory and nothreads
    lanes passed.
- **Built with subagents,** three in all, about 1.33M tokens:

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | builder, then 2 fix rounds by SendMessage | Opus | 740k | about 14 h of it stalled on a wait loop (`traps.md`) |
  | review | Opus | 272k | 18 min |
  | scoped review of fix round 1 | Opus | 318k | 22 min |

  The builder's 58 mutants were all caught. Then the two reviews found 16 more that passed,
  all of one class: a rule tested on one example, where a narrower rule gives the same answer.
  So briefs now name the class up front:
  - a scan, tested at every position;
  - an encoding, tested on bytes where encodings differ;
  - an allowlist, tested against its whole complement;
  - a table-driven check, with its tables written out.
- **Evidence:** the [foundations mutation log](foundations-mutation-log.md): 109 mutations
  caught. I reran the reviews' 16 with their own harnesses, and each is caught.
- **Carried forward:**
  - the Mac's run: its URL row, and the prototype check on Apple's SDK headers;
  - slices 2 and 3;
  - CI has still never run.

### 2026-10-22 — the M2 plan, and curl's URL verdicts by version (PR #12, `afd7951`)

- **The [M2 plan](2026-10-19-m2-plan.md):** one blocking request, plaintext and TLS, in
  three slices.
  - Slice 1 binds no setopt or getinfo option, so it can go before the Apple arm64 run.
  - Slices 2 and 3 follow that run.
  - M2 adds nothing public.
- **Measured before planning:**
  - a `__collect_safe` `curl_easy_perform` with a write callable delivered every byte while
    another thread forced 145,512 collections;
  - without `lock-object` that probe crashed in 6 runs of 6, and with it passed in 6 of 6;
  - Chez's `string` type cuts at an embedded NUL without a word;
  - the TLS faces gave the same verdicts on GnuTLS under 8.20.0 and on OpenSSL under 7.88.1.
- **ADR-0008 amended:** curl's URL verdicts vary by version. 51 of 58 cases agree across
  7.85.0, 7.88.1, 8.5.0 and 8.20.0. The maintainer chose shared answers plus a row per
  libcurl version for the rest.
- **No subagents.**

### 2026-10-19 — M1 slice 2: TLS and HTTP/2 for the test origin (PR #11, `bd215d8`)

- **Per-run TLS material, `tests/make-test-pki.sh DIR`.** It makes ten files: two CAs, and
  four leaves, `good`, `expired`, `wrong-host` and `untrusted`. Each failing leaf has one
  fault the good one lacks. The same commands ran unchanged on OpenSSL 3.5.7, 3.0.13 and
  3.0.11, and on LibreSSL 3.3.6. Nothing is checked in (ADR-0005).
- **The TLS faces.** `h2c` is always on. `--pki DIR` adds:
  - `https`, `https-expired`, `https-wrong-host` and `https-untrusted`, each offering only
    `http/1.1` by ALPN;
  - `raw-tls`, the raw scripts over TLS;
  - `h2`, HTTP/2 by ALPN only.
- **The probe gains `--tls SERVERNAME` and `--alpn LIST`.**
- **`openssl` checks each face, portably,** as the maintainer chose. LibreSSL 3.3.6, the
  Mac's `openssl`, cannot check a hostname. So the checks are three facts (ADR-0005,
  amended):
  - `s_client`'s verify errors and code against the run CA;
  - the leaf it serves, against its file;
  - that leaf's SAN line.

  The code is the first `Verify return code` line, and each TLS 1.3 ticket's later line
  must agree with it.
- **`test-origin-tls`, 87 tests;** `test-origin` grew to 116 and `test-curl-testing` to 265.
- **The stop check holds that nothing but the stop explains an end.** It covers the states
  Node's `close()` never ends, and requires silence right up to the stop and an end within
  500 ms after it. It opens two sets of probes 700 ms apart, and stops twice. A 90-case
  sweep of idle-close mutants failed it on Node 24.18.0 and 20.10.0 alike.
- **Node 20.10.0 passed in Docker,** with OpenSSL 3.0.11 and with LibreSSL 3.3.6 as the
  checker.
- **Limits, measured:**
  - Node 20.10.0 leaves an HTTP/2 connection open after a protocol error the origin sent;
  - the stop check cannot tell a destroy from an exit.
- **Built with subagents,** four in all, about 1.81M tokens:

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | builder, then 4 fix rounds by SendMessage | Opus | 874k | about 4 h |
  | review | Opus | 348k | 30 min |
  | scoped review of rounds 1 and 2 | Opus | 317k | 28 min |
  | scoped review of round 3 | Opus | 272k | 38 min |

  The stop check took three reviews, and the cause was my plan. It never said what proves an
  end was the stop's, so each brief fixed the instances found. The check held once briefed
  by mechanism and checked by the sweep.
- **Evidence:** the [TLS mutation log](tls-mutation-log.md): 159 mutations, 150 caught, and
  the 9 left judged equivalent.
- **Carried forward:**
  - for M2 (M1 plan, §8.8): the good face accepted on each TLS backend, as the control, and
    a face offering both `h2` and `http/1.1`;
  - the Mac's run;
  - CI has still never run.

### 2026-10-18 — M1 slice 1: the test origin, the byte probe and the drift guard (PR #10, `79c6df1`)

- **The plaintext origin, `tests/origin.mjs`,** on Node's standard library only.
  - Two faces listen on `127.0.0.1`, port 0.
  - `http` serves `/status`, `/redirect`, `/chunked`, `/echo` and 404, with no `Date` and
    headers in a fixed order.
  - `raw` plays about 30 scripted byte streams: framings, drips, oversized heads and
    protocol errors.
  - It announces one flat JSON line and exits 0 when its stdin closes. A bad client ends
    only its own connection.
- **The byte probe, `tests/wire-probe.mjs`.** It has no HTTP code: it sends the bytes it is
  given and prints every byte it receives, with timings, as Scheme data. `--reset` resets
  through `resetAndDestroy()`, since `destroy()` sends a FIN (measured).
- **The helpers in `(curl-testing)`.** `call-with-origin` holds every origin to a clean stop:
  stdout ended, nothing on stderr, and exit status 0. An `sh` runner records the status,
  since Chez has no `wait`. The announcement reader, `read-within` and the probes are each
  strict.
- **`test-origin`, 110 tests.** Each scenario's whole bytes, in the suite's own copy, and the
  lifecycle:
  - loopback only, and OS-chosen ports;
  - a clean stop, with open connections destroyed;
  - a stated bound on outliving a killed suite, measured at 19.3 s after a SIGKILL
    mid-probe;
  - bad clients, drip timing, every range's edges, and the 64 KiB head limit.
- **The drift guard (ADR-0017).** `test-drift` passes only when the loaded libcurl's five
  fields equal one row of `tests/known-libcurls.sexp`. The rows are Guix's 8.20.0,
  Ubuntu 24.04's 8.5.0, and the 7.85.0 floor. The floor build now names every optional
  library and checks what it installed.
- **Node in CI.** The floor lane installs Node 20 through a pinned `setup-node`.
  `check-floors` holds every `node-version:` to a step's output, and fails closed on YAML
  it cannot read. Node 20.10.0 passed in Docker.
- **Measured first:**
  - Chez has no sockets;
  - Node 20.10.0 and 24.18.0 write the same bytes;
  - `openssl`'s portability, for slice 2.
- **Built with subagents,** four in all, about 1.58M tokens:

  | Agent | Model | Tokens | Time |
  |---|---|---|---|
  | drift builder, in a worktree | Sonnet | 270k | 20 min |
  | origin builder, 4 rounds by SendMessage | Opus | 714k | about 2.5 h |
  | review | Opus | 306k | 31 min |
  | scoped review | Opus | 287k | 25 min |

  The review's blocker was in my plan. `call-with-origin` took stdout's end as a clean
  stop, so an origin that crashed after answering passed. Slice 5's rule, "passes only on
  positive evidence", had not been applied to a process. The `sh` runner's exit status
  closed it.
- **Evidence:** the [mutation log](instrument-mutation-log.md).
- **Carried forward:**
  - slice 2, TLS and HTTP/2;
  - the Mac's run: its drift row, Node 20.10.0, the drip's own-arrival check, and how
    macOS orders data then a reset;
  - CI has still never run.

### 2026-10-17 — M0 slice 6: the variadic bindings, `make dev` and `make clean` (PR #9, `83b6835`)

- **Binds the variadic entry points once per value type.** `curl_easy_setopt` gets a `long`,
  a pointer and a `curl_off_t` binding, and `curl_easy_getinfo` a pointer one, each through
  `bind-variadic`, whose template carries `(__varargs_after 2)`. `curl-easy-option` reads an
  option's id and type from the loaded library.
- **`test-variadic` round-trips values through libcurl without a transfer:**
  - a pointer through `CURLOPT_PRIVATE`;
  - a `long` through `RTSP_CLIENT_CSEQ`;
  - -1 and other signs through `MAXFILESIZE` (`long`) and `MAXFILESIZE_LARGE` (`curl_off_t`).

  Each round trip gets its own sentinel, and every return code is asserted.
- **`make check-variadic`** plants five unannotated bindings. On every platform
  `test-collect-safe` must refuse each, by name. On Apple arm64, the only ABI where a
  missing annotation fails, `test-variadic` must fail too.
- **Closed the binding-macro routes.** The review found that a macro could change what the
  convention reader reads, a hole dating from slice 4. Now:
  - every macro `src/` defines is a row of `known-macros`;
  - plain macros may not take their input apart or be handed a head;
  - `check-seam` rules (h) and (i) hold each library to its path under `src/`.
- **`make dev` and `make clean`,** with `check-dev` and `check-clean`, which run in a fresh
  copy of the tree. That closes M0's Makefile.
- **Measured at the floor first,** in C, on 7.85.0, 8.5.0 and 8.20.0. 8.20.0 clamps
  `RTSP_CLIENT_CSEQ` and refuses a negative one, keeping the old value. That is why each
  round trip has its own sentinel.
- **Built with subagents,** four in all, about 1.77M tokens:
  - the builder on Opus, in a worktree;
  - an adversarial review on Opus;
  - an Opus fixer resumed for five rounds;
  - a scoped review of the fixes on Opus, which found one more route.

  I forecast one builder and one review. The reader's hole took five rounds, because each
  closed the shapes the last probe used. The design that held named the mechanism, and
  could have been the first brief.
- **Evidence:** the [mutation log](variadic-mutation-log.md). Every check has a red run, and
  every mutation fails its check by name. One known limit is recorded: a phantom binding
  from a quoted operand (PH1).
- **Carried forward:**
  - **The Apple arm64 run gates M2** (the maintainer's decision, 2026-10-17). M2 binds no
    setopt or getinfo option until `make test` and `make check-variadic` pass on the M1.
  - For M2:
    - a check of binding types against libcurl's prototypes;
    - `curlot-types` completeness;
    - `curl-easyoption`'s size;
    - `test-variadic`'s need for RTSP;
    - callables only as a define's whole right-hand side;
    - no nested-pattern helper macros;
    - a `__collect_safe` binder for `curl_easy_perform`.
  - Nothing checks that `src/` comes first in `LIBDIRS`.
  - CI has still never run.

### 2026-10-17 — M0 slice 5: the memory gate and CI (PR #8, `eda03a2`)

- **Valgrind is the memory gate** (ADR-0014). `make test-memory` runs every suite under
  exactly the gate's command, and a suite passes only on evidence from Valgrind's own log:
  its command, the Chez it read, and no errors. It refuses every `VALGRIND_*` variable and
  both `.valgrindrc` files, and holds each suite's options and suppressions to the gate's.
- **One suppression, in the container only.** Loading libcurl there loses one block in Guix's
  glibc. Ubuntu 24.04 loses nothing, so CI passes no suppression.
- **`make check-memory-gate` must see it fail:** a planted overrun, a planted leak, each
  hidden source of options, a forged log, and a run with no evidence.
- **CI's workflow:** the `main`, `floor`, `floor-disabled-api` (two lanes), `nothreads` and
  `memory` jobs. The gate runs on every pull request, push to `main` and tag, and actions are
  pinned to full SHAs. CI states no floor: its build scripts read `packaging/floors.sexp`
  (ADR-0016, amended), and `check-floors` holds every workflow file to that.
- **`make check-nothreads`** requires every public library to refuse, by name, a Chez built
  without threads. It fails on a threaded Chez by design, so CI runs it on a `--nothreads`
  build.
- **Valgrind cannot see Chez's heap.** An overrun into a bytevector passes, and so does a
  dropped block whose address an ftype pointer held. So `test-collect-safe` now holds every
  binding's types to an allowlist, and refuses a heap crossing without a reviewed mark. For
  M2, the maintainer decided on one checked wrapper for bytevector copies, and the counters
  as the leak gate.
- **Built with subagents,** nine in all, about 3.2M tokens, the most yet.
  - Each of three reviews found a class the last fix had left open: a deny list that
    `VALGRIND_LIB` walked round, passes taken from empty output, a pattern variable spelt
    like an allowed type, and a floor redefined in a job's `env:`.
  - The lesson: brief a check as "passes only on evidence", never as "refuses X".
- **Evidence:** the [mutation log](memory-ci-mutation-log.md), in eight parts. Every check
  has a red run, and every mutation fails its check by name.
- **Carried forward:**
  - CI's first run, once billing allows. Expect it to need fixes.
  - For M2: the checked bytevector wrapper, the counters as the leak gate, and `lock-object`
    for every callable C holds (ADR-0013).
  - Valgrind follows no child process, so the Chez processes `test-library-loading` spawns
    run unchecked.

### 2026-10-16 — M0 slice 4: constants and layouts, the convention suite and the floors (PR #7, `ba42f70`)

- **Checks constants and struct layouts against libcurl's own headers.** `test-constants`
  generates one C program from `constants.sls`'s exports and `layouts.sls`'s
  `define-ftype`s. It checks each constant's value, and each field's offset, size and kind.
  A C name follows from its Scheme name. The headers must be no newer than the library
  `(curl)` loads.
- **The structs live in `(curl private layouts)`,** held to struct `define-ftype` forms
  alone.
- **Checks every binding's conventions.** `test-collect-safe` holds every
  `foreign-procedure` and `foreign-callable` to a table, each row quoting the record
  sentence behind it. `curl_easy_perform` and `curl_multi_poll` already have
  `__collect_safe` rows (ADR-0013).
- **The floors have one source,** `packaging/floors.sexp` (ADR-0016). `make check-floors`
  holds the README to it, and the suites hold the code to it by behaviour.
- **`check-seam` rules (f) and (g)** keep `define-ftype` in layouts and stop any library
  re-exporting a Chez name. A function ftype would bind C that no other check sees.
- **The first macOS run,** on the maintainer's M1, passes all 13 suites. Two fixes got it
  there. A bare `mktemp -d` ignored `TMPDIR` on macOS, and Homebrew installs Chez as
  `chez`.
- **Built with subagents,** eight in all, about 2.1M tokens: the builders on Opus, Opus and
  Sonnet, two reviews on Opus, and two fix rounds.
  - The first review found that function ftypes could bind C unseen, and that nothing tied
    the headers to the library. Fields of the wrong kind passed, a test asserted message
    text, and a constant's C name was free text.
  - The review of the fixes walked round the `define-ftype` rule three ways: re-export, a
    macro argument, and an exported macro. That was a flaw in the fix brief, which named too
    narrow a class.
- **Evidence:** the [mutation log](constants-mutation-log.md), in six parts. Every check has
  a red run, and every mutation fails its check by name.
- **Carried forward:**
  - CI's floor lane must point both `C_INCLUDE_PATH` and `CHEZ_CURL_LIBCURL` at curl
    7.85.0, and CI's workflow joins what `check-floors` holds.
  - Known limits: the kind check can't tell a pointer from an aggregate of the same size,
    a name built at expansion is out of the convention suite's reach, and rule (g) sees
    bindings only.
  - Linux on arm64 and macOS on amd64 have not run.

### 2026-10-16 — M0 slice 3: loading libcurl, `(curl)` and the seam check (PR #6, `bfc3aa6`)

- **Loads libcurl as ADR-0002 says.** Discovery is a pure function of the environment: the
  override, or one candidate list per world. `native.sls` then loads once, reads
  `curl_version_info` first, checks the floor and SSL, calls `curl_global_init` once,
  binds every entry point after `foreign-entry?` finds it, and runs the two API probes.
- **Refusals stick.** Each is one of six reason symbols and carries the library's report
  once its version is read. `(curl private load-state)` records the first failure and raises
  it again at every later reference, so libcurl is never loaded twice.
- **`(curl)` reports what it loaded:** the path, its source, the version, the features and
  the TLS backend. `make build` is the preflight that prints it.
- **Refuses an unusable Chez by name:** one older than 10.4.0, a 10.4.0 pre-release, or one
  without threads, at expansion.
- **`check-seam` guards ADR-0007's boundary with allowlists,** and `make test` runs it.
  Every `src/` library is in one of the two families, and file endings Chez would load but
  the check can't read are refused by name.
- **Tests without the real thing:** decoy libcurls compiled at test time, a C oracle that
  reads the same library through `dlopen`, and an in-process suite for `native.sls`.
- **Built with subagents,** eight in all, about 2.8M tokens: the pure core and the native
  layer on Opus, `check-seam` on Sonnet in its own worktree, two reviews on Opus and three
  fix rounds.
  - The first review found a flaw in the brief itself: its import-order rule contradicted
    ADR-0007. It also found refusals that didn't stick, and tests that would fail on CI.
  - The second review found fixes that blocked only the reviewer's examples, a cleanup that
    could remove the wrong directory, and rules tested only in scratch.
- **Evidence:** the [mutation log](loading-mutation-log.md), in six parts. Every check has a
  red run, and every mutation fails its check by name.
- **Carried forward:**
  - Loading GnuTLS's libcurl leaks a block in p11-kit, which fails ADR-0014's gate. Decide
    before slice 5.
  - At M3, a first reference to `(curl)` from a second thread, while the load runs, raises
    `cyclic dependency`.
  - CI must run `make build`, which `make test` doesn't. The disabled-API lane should run the
    preflight and expect `missing-api`, rather than the full suite.
  - Nothing has run on macOS or arm64 yet.

### 2026-10-04 — M0 slice 2: the test harness (PR #5, `9bacc6d`)

- **Pinned SRFI-64.** `vendor/chez-srfi` is a submodule at `7879b52`, recorded in
  `Akku.lock`. `make deps` links it and never fetches. `make check-pins` holds the lock, the
  gitlink and the checkout equal, on the host.
- **Built the test loop.** `make test` runs every suite under GNU `timeout` (or `gtimeout`),
  names each as pass, FAIL or HUNG, and fails if any failed or hung, or if none exists.
- **Turned the suite rules into checks.**
  - `check-suites` requires the shared exit form last, and allows only `(exit 1)` before it.
  - `check-test-fails` plants eight bad cases, and `make test` must fail on each, by name.
- **Shared helpers** live in `tests/curl-testing.sls`. The exit verdict is 0 or 1, never a
  count, because exit statuses wrap at 256.
- **Took git out of the container again.** In a git worktree, the container's git could read
  nothing, so `make test` and `make check-guix` failed there. A `no-git` self-test assertion
  keeps it out (ADR-0006 amended).
- **Built with subagents.** Sonnet did the pins, Opus the harness core and an adversarial
  review, and Sonnet the review's fixes. The review found the worktree failure, a flaw in
  the brief itself.
- **Evidence:** the [mutation log](test-harness-mutation-log.md). Each check has a red run,
  and each mutation fails its check by name. The rewritten `check-suites` got fresh mutants
  after the fixes.
- **Carried forward:**
  - `capture-command` shares one counter across threads and writes predictable `/tmp`
    names. Fix it before the first threaded suite (M3).
  - `check-suites` refuses a suite that starts with a `#!` line.
  - The Node origin's helpers wait for the slice that adds `tests/origin.mjs`.

### 2026-10-04 — M0 slice 1: the pinned container and the Makefile skeleton (PR #4, `e8a2f63`)

- **Built ADR-0006's container, with Valgrind.** `scripts/guix-env` runs the pinned
  toolchain with no network. `make check-guix` tests the launcher on the host (60 checks),
  then checks the container from inside. A cached start takes about 1.5 s.
- **Checked the help.** `check-help` holds `make help`'s own listing equal to `.PHONY`,
  both ways.
- **Measured, and amended ADR-0006:**
  - the pinned toolchain has no `cc`, so the container exports `CC`;
  - `--emulate-fhs` does not let Guix's Chez load a library by bare name;
  - `LD_LIBRARY_PATH` does, so the self-test asserts that such a load fails.
- **Evidence:** the [mutation log](guix-env-mutation-log.md) records 50 mutations, each
  failing its check by name. The red run caught a launcher test that passed for the wrong
  reason.
- **Carried forward:** `GOAL`'s `MAKECMDGOALS` branch stays unexercised until a target
  reaches `require-tools` through a prerequisite, which is slice 2's `test`.

### 2026-10-04 — living brief, harness plan, memory and test records (PR #3, `ea56eb4`)

- **The brief is a living document,** accepted for M0. It cites the records and defers to
  them where they disagree.
- **Recorded how M0 checks itself:**
  - ADR-0014: Valgrind on Linux is the memory gate, and it must be seen to fail.
  - ADR-0015: SRFI-64 comes from a vendored chez-srfi pinned in `Akku.lock`, and the suite
    rules are checks.
- **Planned the harness.** The harness plan covers what M0 copies from chez-cmark-gfm and
  chez-libuv, seven improvements on them, CI's lanes, and five slices.
- **Corrected two records:**
  - ADR-0006 gained Valgrind. It had been lost by copying cl-commonmark-gfm's container
    rather than chez-cmark-gfm's.
  - ADR-0013's E5 figures are chez-http-server's, measured on macOS only.
- **Renamed** `CHANGELOG.org` to `CHANGELOG.md`.
- **Carried forward:** close-outs written after a merge still land one PR late, as this
  one does.

### 2026-10-04 — ledger, constraints and the engine records (PR #2, `9077e28`)

- **Moved the ledger to `.plans/`.** AGENTS.md names this file as the ledger and
  `global-constraints.md` as the hard rules every task brief must follow. `/.superpowers/`
  is git-ignored plugin scratch.
- **Recorded the brief's engine rules.** ADR-0012 (accepted): one engine thread owns every
  transfer handle. ADR-0013 (proposed until spike E1): blocking calls are `__collect_safe`,
  and so is every callback they can invoke.
- **Carried forward:** close-outs written after a merge land one PR late, as this one did.

### 2026-10-04 — open decisions settled (PR #1, `407a8c5`)

- **Settled:** D1 to D11, as ADR-0001 to ADR-0011. That is the brief's D1 to D5, plus
  D6 to D11 raised while checking the brief against this host.
- **What changed the brief:**
  - Chez 10's `(__varargs_after n)` removed the C shim (ADR-0001).
  - Guix Chez cannot load the host's libcurl, so discovery reads which world it runs in
    (ADR-0002).
  - The floor moved to 7.85.0 for `CURLOPT_PROTOCOLS_STR` (ADR-0003).
  - A container without `--network` keeps tests on loopback (ADR-0006).
- **Carried forward:** the probes run while deciding are M0's first tests in waiting:
  - varargs setopt;
  - the census of the options API;
  - world detection via `/proc/self/maps`;
  - `curl_url`'s verdicts;
  - the header-API probe;
  - the loopback-only container.

  They lived in session scratch and need writing as real tests.
