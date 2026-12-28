# Contributing to chez-curl

Thank you for helping. A **small fix** needs only the checks below. A small
fix is a typo, a documentation fix, or a bug with a test that shows the bug.
**Bigger work** starts as an issue, so that the design is agreed before the
code is written. Bigger work is a new export, a change to what a call
returns or raises, a new libcurl option, or a new platform. The library
checks every value before the value reaches C. A change to those checks is a
design decision, not a fix.

## Setup

The tests need more than the library needs.
[The Requirements section of README.org](README.org) lists what the tests
need. The tests also need a C compiler and the libcurl headers. The
`chezscheme` package of Ubuntu 24.04 is too old. Build Chez from source, as
`scripts/ci/build-chez.sh PREFIX` does for CI, or use the Guix Chez or the
Homebrew Chez. `packaging/debian-prereqs.txt` lists the packages that the CI
test jobs install. Then:

```sh
git clone https://github.com/Kiyomi-Computation-Systems/chez-curl.git
cd chez-curl
git submodule update --init --recursive
make test
```

The submodules are chez-srfi, for the SRFI-64 library of the tests, and
jsonparse, for one example. `make help` lists every target.
`make test SUITES=tests/test-NAME.sps` runs one suite. `make build` prints
the libcurl that the tests will load. To test another libcurl, set
`CHEZ_CURL_LIBCURL` to its absolute path.

**On Guix,** `scripts/guix-env` runs a pinned container that has every tool:
`scripts/guix-env make test`. The container has no git, and its only network
is loopback. Fetch, commit and push on the host. `make check-guix`, run on
the host, tests the container.

## The checks

CI runs these jobs on every pull request that changes more than `.plans/`
notes, on Linux amd64. Keep every job
green:

- `main`: every action is pinned to a commit. Then `make build`, `make test`
  and the checks that `make test` does not run: `make check-pins`,
  `make check-test-fails`, `make check-variadic`, `make check-dev` and
  `make check-clean`.
- `gnutls`: `make test` on the Ubuntu libcurl that uses GnuTLS.
- `floor` and `current`: `make test` on a libcurl built from source, at the
  oldest supported version and at the current release.
- `floor-disabled-api`: `make build` must refuse a libcurl that was built
  without an API that chez-curl needs.
- `nothreads`: `make check-nothreads`, on a Chez built without threads.
  Every public library must refuse to load there.
- `memory-1` and `memory-2`: every suite under Valgrind, in two shards.
  First, `make check-memory-gate` shows that the gate fails on a planted
  overrun and a planted leak.
- `site`: `make check-site` and `make site`, on the Ubuntu Chez. The docs
  site must render, and its links and anchors must resolve.

**macOS is not in CI,** and no macOS job will be added. The maintainer runs
the suites on a Mac, with the Apple libcurl, before each release that changes code. If you
change how libcurl is found or how a C function is bound, run `make test` on
a Mac too. If you change a variadic binding, also run `make check-variadic`
on a Mac. If you cannot, say so in the pull request.

## When you change…

- **An export:** give the export a comment with its type, in Typed Racket
  style. Add an entry to `docs/reference.md` (`tests/test-reference.sps`)
  and a row to `tests/test-printed.sps`.
- **A suite:** a `tests/test-*.sps` file ends with
  `(exit (suite-exit-status runner))`, or `make check-suites` fails. Add a
  new suite to `MEMORY_SUITES_1` or `MEMORY_SUITES_2` in the Makefile.
  `make check-memory-gate` fails until the two lists together run every
  suite one time.
- **`docs/`:** the pages are for people who use the library. Keep the pages
  short, and follow [Writing the docs](#writing-the-docs).
  - A new page goes in the "The pages" list of `docs/README.md`, in the
    Documentation list of README.org, and in `site/pages.sls`, with the same
    label and in the same order. `make test` fails until both lists link the
    page. `make check-site` fails until the site navigation matches.
  - `make check-site` is not part of `make test`. It needs the cmark-gfm
    library, and `make site-deps`, which you run one time on the host.
  - A Scheme block in a page is either a run of whole lines of a file in
    `examples/`, byte for byte, or a fragment. When you change a comment in
    an example, change the page that shows the comment in the same commit.
  - `make test` runs every example and compares its output with its file in
    `examples/expected/`.
- **The floors:** the oldest supported Chez, libcurl and Node.js are in
  `packaging/floors.sexp`. The Requirements section of README.org and the
  two source files that enforce a floor must agree with that file.
  `make check-floors` fails if README.org disagrees, or if a workflow states
  a floor, and `test-verify` and `test-require-threaded` check the code.
- **What the package ships:** `.akkuignore` keeps `site`, `tests` and
  `vendor` out of an Akku install, and `.gitattributes` keeps `.plans/` and
  `AGENTS.md` out of a release archive. When you change one of these files,
  `Akku.manifest`, or a top-level directory, run `make check-akku` on a Guix
  host. It installs the package as a user of the library would. `make test`
  and CI do not run it.
- **A workflow:** each `uses:` line gives a full commit SHA, with the tag in
  a comment.
- **The Makefile:** give each new target a `## ` description and a place in
  `.PHONY`. `make check-help` fails when a target has one without the other.
- **A pin:** `make check-pins` fails unless `Akku.lock`, the gitlink and the
  checkout give the same chez-srfi commit.
- **What ships:** a release archive is `git archive` of the tag. The archive
  leaves out `.plans/` and `AGENTS.md`.

## Code

- Libraries are R6RS `.sls` files under `src/`. Each library contains its own
  code, with no shared include files. R6RS forbids assignment to an exported
  variable, so reach mutable state through procedures.
- The public libraries are `(http-client)`, `(curl)` and
  `(curl unsupported)`. `make check-seam` checks the imports of every
  library.
- **Functional core, imperative shell:** pure code decides what to do, and a
  thin shell makes the C calls.
- **Handle C safely.** [AGENTS.md](AGENTS.md) has the full list of rules and
  traps, and `.plans/traps.md` has the incident behind each trap.
- Linux and macOS are supported, on amd64 and arm64. Windows is not
  supported.

## Tests

- Write the test first, and watch the test fail before you make it pass. A
  test that passes whether the code is right or wrong is worse than no test.
- A change in behaviour comes with a test that fails without the change.
- Assert complete values, not substrings. Assert what was raised, not only
  that something was raised.
- SRFI-64 turns a raise in the actual expression of a test into `#f`. Never
  expect `#f` from code that can raise.
- Chez fixes no order for the arguments of a call, and `map` fixes no order
  for its calls. Do not depend on either order.
- Test what the code does, never what a comment claims.

## Writing the docs

Many readers of README.org and `docs/` do not have English as their first
language. Some readers use a translation tool. Write for them:

- **Use the standard term.** A procedure *returns* a value and *raises* a
  condition. You *set* a variable or a key. A page *describes* something. A
  server sends a *response*. Do not write that a call "gives" or "answers"
  a value.
- **One idea per sentence.** Keep a sentence under about 25 words. Give every
  sentence its subject and its verb. An entry of `docs/reference.md` may
  open with the verb: "Returns …", "Raises …".
- **Repeat the noun.** Write "the Guix libcurl", not "Guix's". Do not use
  "it" when the noun is more than one clause back.
- **No idioms.** Write "immediately" or "at the same time", not "at once".
  Write "only", "except", "otherwise", "for example", "complete" and
  "separate".
- **"Once" means "one time".** Write "after" or "when" for the conjunction.
- **Write "is not a",** not "is no".
- **Give a reason with words:** "fails the transfer with reason
  `body-not-replayable`".
- **One word for one thing.** Write "character", "piece" and "libcurl
  version" on every page. A value *contains*, a jar or a buffer *stores*,
  and a key or an argument is *accepted*. A check *refuses* a value.
- **Do not change a fact to make a sentence simpler.** If the plain sentence
  would say less, write two sentences.

## Pull requests

- Commit messages and pull request titles follow
  [Conventional Commits](https://www.conventionalcommits.org): `feat:`,
  `fix:`, `docs:`, `test:`, `ci:`. Pull requests are squash-merged.
- Say where you ran `make test`, and on which libcurl. CI runs on Linux
  amd64 only.
- A change that users can see gets an entry under `## [Unreleased]` in
  [CHANGELOG.md](CHANGELOG.md).
- The maintainer makes the releases. A release changes `Akku.manifest`,
  CHANGELOG.md, and the clone lines in README.org and `docs/quickstart.md`
  together. `tests/test-manifest.sps` fails when they differ.

## How the project is developed

Each lasting decision has a numbered record in `.plans/decisions/`.
`.plans/progress.md` records the state of the project.
[AGENTS.md](AGENTS.md) contains the rules in full, and the lessons behind
them. A rule that a check enforces applies to every change. These files are
in the repository, not in a release archive.

## Security

Do not open a public issue for a suspected vulnerability.
[SECURITY.md](SECURITY.md) explains how to report it privately.
