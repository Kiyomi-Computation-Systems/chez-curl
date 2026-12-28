# ADR-0043: Akku is prepared for: an `.akkuignore`, akku 1.2.0 in the container, and `make check-akku`

- **Status:** Accepted
- **Date:** 2026-12-28
- **Scope:** what chez-curl needs in its tree before it is published to Akku. Publishing itself
  is not in it.
- **Settles:** which paths Akku must not scan, where `akku` runs, and the check that an install
  gives a consumer the libraries and nothing else. The maintainer asked for it on 2026-12-28:
  akku in the Guix container, at 1.2.0, and the ignore files set up.
- **Related:**
  - [ADR-0042](0042-a-docs-site-and-github-releases.md), decision 10: Akku stays out, and
    `.akkuignore` waits with it. This record ends the wait for `.akkuignore`; the publish is
    still to come;
  - [ADR-0041](0041-a-json-example-takes-jsonparse.md), consequences: with no `.akkuignore` the
    package would hold the submodules' libraries;
  - [ADR-0006](0006-pinned-guix-container.md): the container has no network and no git;
  - [ADR-0015](0015-test-harness-and-scheme-dependencies.md): `Akku.manifest` has no `depends`
    and no `scripts`;
  - chez-sqlite3's `tests/check-akku.sh`, which this check is adapted from. It runs on the
    host; there the container has no akku.

## Context

On `main` at `784f2f1`. The pinned Guix has akku 1.1.0, and upstream's newest tag is `v1.2.0`
(`4e734df`), which runs the `curl` program where 1.1.0 loaded libcurl. Measured in the
container with 1.1.0, then again with 1.2.0, with the same results:

- **With no `.akkuignore`, `akku install` of the package never finishes:** stopped at 300 s. A
  consumer's install would hang.
- **Each top-level path was put back alone,** the others ignored:
  - `tests`: the install runs past 40 s and is stopped. Akku parses every Scheme source it
    scans, and its parser does not finish on a file there;
  - `site`: 8 `(site ...)` libraries land on the consumer's library path;
  - `vendor`, with the submodules checked out as a recursive clone holds them: 1,244 files
    of chez-srfi, jsonparse and byte-machine land, libraries and included files. `git archive` leaves a submodule's files out, so
    an archive alone does not show this;
  - `.github`, `docs`, `examples`, `packaging`, `scripts` and `build`: nothing more lands. The
    examples and `build-site.sps` are programs, and Akku installs no program of a dependency.
- **With `site`, `tests` and `vendor` ignored,** the install takes about 2 s and gives 22
  library files, `src/`'s 21 with `curl/main.sls` beside `curl.sls`, and `LICENSE`.
- **A lock that names a directory needs no network,** so the install runs in the container.

## Decision

1. **`.akkuignore` lists `site`, `tests` and `vendor`,** and nothing else: each is there
   because the check fails without it.
2. **akku 1.2.0 joins `manifest.scm`,** as a package defined there: Guix's own `akku` with
   1.2.0's source, named by the commit its tag names and held by its hash, and its wrapper
   putting curl's programs on `PATH` in place of libcurl on `LD_LIBRARY_PATH`. `channels.scm`
   stays where it is: a bump would move every tool. `make check-guix` requires akku in the
   profile, and `akku version` to print 1.2.0. The definition goes once the pinned Guix has
   1.2.0 or later.
3. **`make check-akku` installs the package as a consumer would,** in two halves:
   - `tests/check-akku.sh`, on the host, for git: `git archive` of the tracked files as they
     are on disk into `build/check-akku/pkg`, which must leave out `.plans` and `AGENTS.md`
     and hold `.akkuignore`, `Akku.manifest`, `LICENSE` and `src/curl.sls`; then the
     submodules' checkouts copied in;
   - `tests/check-akku-install.sh`, through `AKKU_ENV`, by default `scripts/guix-env`: a
     consumer whose lock names that directory, `akku install` under a limit, then only
     `src/`'s libraries, each of them, and the legal notices may have landed, and a program
     with Akku's library path alone calls into `(curl)`, `(curl unsupported)` and
     `(http-client)`.
   An empty `AKKU_ENV` runs the second half with the host's akku and Chez.
4. **`make test` and CI do not run it:** it needs git and akku together, and CI has no Guix.
   It is run before a release, and whenever `.akkuignore`, `.gitattributes`, `Akku.manifest`
   or a top-level directory changes.
5. **`.gitignore` lists `/.akku/`,** what an `akku install` in the checkout writes, which
   `make site-deps` already uses when it is there.
6. **Publishing is the maintainer's step, and a later one:** `akku publish` signs with the
   maintainer's key and cannot be taken back.

## Rejected

- **Guix's akku 1.1.0:** the maintainer asked for 1.2.0, the version a publish will use.
- **Bumping `channels.scm` for it:** no Guix commit read here has akku 1.2.0, and a bump moves
  Chez, libcurl and Node under every suite.
- **The whole check on the host,** as chez-sqlite3's: the host has no akku, and the container
  holds one version for everyone.
- **git in the container:** ADR-0006 keeps it out.
- **Ignoring every path but `src`:** an entry the check cannot fail without is one nobody can
  tell is needed.

## Consequences

- The check was watched to fail: without `site`, naming the 8 libraries; without `tests`, at
  its limit; without `vendor`, naming chez-srfi's files; and with `AGENTS.md`'s
  `export-ignore` removed.
- The container keeps none of the caller's environment, so `AKKU_INSTALL_LIMIT` is handed to
  the second half by `env`.
- What Akku's own archive of a tag holds is not measured here: the check models it as `git
  archive` plus the submodules, the larger of the two it could be.
