#!/bin/sh
# check-akku: install this package with Akku the way a consumer would, and
# check what lands on the consumer's library path (ADR-0043).
#
# This half runs on the host, since it needs git, which the container does
# not have (ADR-0006). It unpacks `git archive` into build/check-akku/pkg,
# which is what Akku's archive serves for a tag, so .gitattributes'
# export-ignore rules apply. `git stash create` snapshots tracked files as
# they are on disk, so uncommitted edits to them, and new files once
# `git add`ed, are what gets tested. Then:
#
#   0. the archive must leave out .plans and AGENTS.md, and hold
#      .akkuignore and src/curl.sls, so that an empty archive cannot pass.
#
# It then copies the vendor/ submodules' checkouts into the package, as a
# recursive clone of the tag would hold them.
#
# The other half, tests/check-akku-install.sh, needs akku and Chez. It runs
# through AKKU_ENV, by default scripts/guix-env, whose container has both
# and no network: the consumer's lock names a directory, so the install
# fetches nothing. On a host with akku and a threaded Chez of its own, pass
# an empty AKKU_ENV, with AKKU and CHEZ naming them if they are not on PATH.
#
# The work goes under build/, inside the checkout, because the container
# sees nothing outside it.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
AKKU_ENV=${AKKU_ENV-scripts/guix-env}

fail() { echo "check-akku: $*" >&2; exit 1; }

for tool in git tar; do
  command -v "$tool" >/dev/null 2>&1 ||
    fail "$tool not found; this half of the check runs on the host"
done

cd "$root"
[ "$(git rev-parse --show-toplevel)" = "$root" ] ||
  fail "$root is not the top of a git checkout"

work=build/check-akku
rm -rf "$work"
mkdir -p "$work/pkg"

# A pipeline's status is its last command's, so the archive goes through a
# file: under set -e, a failing git or tar fails the script. `git stash
# create` prints nothing when the tree is clean.
ref=$(git stash create)
git archive --format=tar "${ref:-HEAD}" > "$work/pkg.tar"
(cd "$work/pkg" && tar -xf -) < "$work/pkg.tar"

# 0. What the archive ships: no design records, and the package.
tar -tf "$work/pkg.tar" > "$work/archive.txt"
awk -F/ '!seen[$1]++ { print $1 }' "$work/archive.txt" > "$work/archive-top.txt"
for record in .plans AGENTS.md; do
  ! grep -qxF "$record" "$work/archive-top.txt" ||
    fail "the package would ship $record; .gitattributes must mark it export-ignore"
done
for needed in .akkuignore Akku.manifest LICENSE src/curl.sls; do
  grep -qxF "$needed" "$work/archive.txt" ||
    fail "the archive holds no $needed, so it cannot be the package; a new file must be 'git add'ed"
done

# The archive's vendor/ directories are empty: git archive leaves a
# submodule's files out. A recursive clone of the tag holds them, and Akku
# installs every library it finds, so chez-srfi's, jsonparse's and
# byte-machine's would land on a consumer's library path. The checkouts are
# copied in, so that the install shows .akkuignore keeps them out.
for needed in vendor/chez-srfi/%3a64.sls vendor/jsonparse/src/jsonparse/easy.sls; do
  [ -f "$needed" ] ||
    fail "no $needed; run 'git submodule update --init --recursive' on the host"
done
cp -R vendor/. "$work/pkg/vendor/"
find "$work/pkg/vendor" -name .git -exec rm -rf {} +

# The word splitting is meant: AKKU_ENV is a command and its arguments, or
# nothing. The container keeps none of the caller's environment, so the
# limit is handed over by env.
# shellcheck disable=SC2086
$AKKU_ENV env ${AKKU_INSTALL_LIMIT:+AKKU_INSTALL_LIMIT="$AKKU_INSTALL_LIMIT"} \
  sh tests/check-akku-install.sh "$work"

# The second half's exit status is not proof that it ran: scripts/guix-env
# under GUIX_ENV_DRY_RUN=1 prints its command and exits 0. Its last act is
# to write this file, in the work directory this run made.
[ "$(cat "$work/passed" 2>/dev/null)" = "check-akku-install: passed" ] ||
  fail "tests/check-akku-install.sh did not run to its end: no $work/passed (is GUIX_ENV_DRY_RUN set, or AKKU_ENV a command that runs nothing?)"
