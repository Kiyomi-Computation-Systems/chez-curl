# The release of 0.1.3, and its publish to Akku

Run on 2026-12-28 (EST) by the session that prepared it. `v0.1.3` is the signed tag object
`db94c17` on `bc00761`, the squash of PR #73. The close-out is in
[the ledger](../../progress.md).

## What is kept here

| File | What it is |
|---|---|
| [notes-v0.1.3.md](notes-v0.1.3.md) | The GitHub Release's notes: CHANGELOG.md's `[0.1.3]` entry, 945 bytes. |
| [akku/gpg-wrapper.sh](akku/gpg-wrapper.sh) | The `gpg` put first on `PATH`: it adds `--local-user` with the release key. |
| [akku/signer-proof.txt](akku/signer-proof.txt) | Through the wrapper a scratch file's signature is the release key's; without it, signing fails; the key akku attaches is the release key alone. `$S` stands for the run's scratch directory. |
| [akku/publish-dry-run.txt](akku/publish-dry-run.txt), [akku/record-dry-run.akku](akku/record-dry-run.akku) | `akku publish` answered `n`: the record, and nothing signed. |
| [akku/akku-publish.sh](akku/akku-publish.sh) | The publish script, chez-sqlite3's with the names changed. It answers `y` only when akku's record is byte-equal to the dry run's and names the tag and its commit. |
| [akku/publish-gate-n.txt](akku/publish-gate-n.txt), [akku/publish-gate-y.txt](akku/publish-gate-y.txt) | The script watched with a `gpg` that refuses: a wrong reference is answered `n`; the right one `y`, and akku stops at its signing. |
| [akku/attempt-1/publish.txt](akku/attempt-1/publish.txt) | The first publish, 18:57 EST: signed, then `curl: (28)` after 300 s. akkuscm.org answered nothing over IPv4 or IPv6 then, while github.com answered 200. |
| [akku/publish.txt](akku/publish.txt) | The second publish, 20:19 EST (01:19 UTC on 2026-12-29): `Queued` three times. |
| [akku/upload/](akku/upload/) | The three files uploaded: the record, its signature and the key. |
| [issue-60/vg-wrapper.sh](issue-60/vg-wrapper.sh) | Issue #60's probe: the memory gate's Valgrind, following children. |
| [issue-60/chez-processes.txt](issue-60/chez-processes.txt) | The probe's 401 processes where Valgrind ran Chez itself: errors, bytes definitely lost, suite, program. |

## Not kept

- `make check-akku`'s output on `bc00761`: it was read, passing, and not saved.
- The probe's 4,670 Valgrind logs, under the git-ignored `build/probe60/`.
- `make check-akku` was not run in the publish's fresh clone. It passed in the main checkout
  on the same commit.

## Still to come

1. akkuscm.org lists chez-curl 0.1.3. At 01:20 UTC on 2026-12-29 its page answered 404 and
   the index held no entry.
2. Then `akku install` from the index in a throwaway project, and `check-akku`'s consumer
   program run there.
3. Then the docs' Akku lines, in a PR of their own.
