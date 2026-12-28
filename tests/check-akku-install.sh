#!/bin/sh
# check-akku's second half: tests/check-akku.sh runs it, inside the
# container by default, with the work directory it made as the argument
# (ADR-0043). WORK/pkg holds the package as `git archive` gives it.
#
# A consumer project is made in WORK/consumer. Its Akku.lock points the
# package at WORK/pkg, a directory, so `akku install` fetches nothing.
# After the install:
#
#   1. what the package installs, by the consumer's .akku/list, must be
#      R6RS libraries and its legal notices alone (LICENSE, and any file
#      Akku takes for one): each library a copy of a .sls file under the
#      archive's src/, and each of those landing. Any other kind of entry
#      fails, a program among them. The docs site's (site ...) libraries,
#      and the vendor/ submodules' when a clone holds them, would land on
#      every consumer's library path; .akkuignore keeps them out. The
#      site's are named first.
#   2. a consumer program, run with only the library path that
#      .akku/bin/activate sets, must import (curl), (curl unsupported) and
#      (http-client), and call into each: libcurl parses a URL, so the
#      load is real, and nothing is sent. The variables activate builds
#      that path from are cleared first, so no library from elsewhere
#      answers an import.
#
# Akku parses every Scheme source it scans, and its parser never finishes
# on a file under tests/: without `tests` in .akkuignore the install runs
# for ever. So the install has a limit, AKKU_INSTALL_LIMIT seconds, and
# passing it fails.
#
# Akku.manifest names no runtime dependency, and this check installs none:
# it fails if one is named.
#
# AKKU and CHEZ name akku and a threaded Chez that finds libcurl
# (ADR-0002); the container exports CHEZ and CHEZ_CURL_LIBCURL.
set -eu
AKKU=${AKKU:-akku}
CHEZ=${CHEZ:-scheme}
limit=${AKKU_INSTALL_LIMIT:-120}

fail() { echo "check-akku: $*" >&2; exit 1; }

[ $# -eq 1 ] || fail "usage: check-akku-install.sh WORK"
[ -f "$1/pkg/Akku.manifest" ] ||
  fail "no $1/pkg/Akku.manifest; run make check-akku, which makes it"
work=$(cd "$1" && pwd)
pkg=$work/pkg

case $limit in
  ''|*[!0-9]*|0*) fail "AKKU_INSTALL_LIMIT is '$limit'; give a whole number of seconds, from 1" ;;
esac
[ "${#limit}" -le 5 ] || fail "AKKU_INSTALL_LIMIT is '$limit'; give at most 99999 seconds"

for tool in "$AKKU" "$CHEZ"; do
  command -v "$tool" >/dev/null 2>&1 ||
    fail "$tool not found; AKKU and CHEZ name akku and Chez if they are not on PATH"
done

# AKKU and CHEZ as absolute paths, since the check runs them from its own
# directories: command -v gives a found name's path, and a relative path
# as it was given.
absolute() {
  found=$(command -v "$1")
  case $found in
    /*) echo "$found" ;;
    *) echo "$PWD/$found" ;;
  esac
}
AKKU=$(absolute "$AKKU")
CHEZ=$(absolute "$CHEZ")

# Whatever is still running at exit is stopped: the install and its
# watchdog, when an interrupt, a hangup, a quit or a failure ends the
# check during them. Untrapped, those signals would end the check without
# its exit trap.
akku=
watchdog=
cleanup() {
  [ -z "$watchdog" ] || kill "$watchdog" 2>/dev/null || :
  [ -z "$akku" ] || kill "$akku" 2>/dev/null || :
}
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 131' QUIT
trap 'exit 143' TERM

# The package's name and version on one line, then one runtime dependency
# per line.
cat > "$work/manifest.ss" <<'SCHEME'
(with-input-from-file "Akku.manifest"
  (lambda ()
    (let loop ()
      (let ((d (read)))
        (cond ((eof-object? d) (error 'check-akku "no akku-package form"))
              ((and (pair? d) (eq? (car d) 'akku-package))
               (display (car (cadr d))) (display " ")
               (display (cadr (cadr d))) (newline)
               (for-each (lambda (dep) (display (car dep)) (newline))
                         (cond ((assq 'depends (cddr d)) => cdr)
                               (else '()))))
              (else (loop)))))))
SCHEME
manifest=$(cd "$pkg" && "$CHEZ" -q --script "$work/manifest.ss") ||
  fail "could not read Akku.manifest"
package=$(echo "$manifest" | sed -n '1s/ .*//p')
version=$(echo "$manifest" | sed -n '1s/.* //p')
depends=$(echo "$manifest" | sed '1d')
[ -n "$package" ] && [ -n "$version" ] || fail "Akku.manifest gave no name and version"
[ -z "$depends" ] ||
  fail "Akku.manifest names a runtime dependency ($(echo $depends)), and this check installs none"

rm -rf "$work/consumer"
mkdir "$work/consumer"
cd "$work/consumer"
cat > Akku.manifest <<MANIFEST
#!r6rs
(import (akku format manifest))
(akku-package ("check-akku-consumer" "0.0.0")
  (synopsis "check-akku's consumer") (authors "check-akku") (license "MIT")
  (depends ("$package" "^$version")))
MANIFEST
cat > Akku.lock <<LOCK
#!r6rs
(import (akku format lockfile))
(projects ((name "$package") (location (directory "$pkg"))))
LOCK
echo "check-akku: installing $package $version as a consumer would"
# The watchdog marks the limit before it stops the install, so the mark is
# there by the time the install's wait returns; it is stopped once the
# install ends, so it doesn't go on polling a process ID already reaped.
"$AKKU" install > install.log 2>&1 &
akku=$!
( i=0
  while [ "$i" -lt "$limit" ] && kill -0 "$akku" 2>/dev/null; do sleep 1; i=$((i + 1)); done
  if kill -0 "$akku" 2>/dev/null; then
    touch "$work/timed-out" 2>/dev/null || :
    kill "$akku" 2>/dev/null || :
  fi ) &
watchdog=$!
status=0
wait "$akku" || status=$?
akku=
kill "$watchdog" 2>/dev/null || :
wait "$watchdog" 2>/dev/null || :
watchdog=
if [ "$status" -ne 0 ]; then
  cat install.log >&2
  [ ! -e "$work/timed-out" ] ||
    fail "akku install ran past ${limit}s and was stopped; a file it scans may never finish parsing (.akkuignore must list tests and vendor)"
  fail "akku install failed"
fi
[ -s .akku/list ] || { cat install.log >&2; fail "akku install wrote no .akku/list"; }

# 1. The package installs R6RS libraries and its legal notices alone. Each
# library that lands is a copy of a file under the archive's src/, and each
# file there lands. Akku names a file by its library and by the Schemes it
# suits (engine.chezscheme.sls, and curl/main.sls beside curl.sls), so
# files are matched by content, not by path.
awk -F '\t' -v p="$package" '$2 == p && $3 != "r6rs-library" && $3 != "legal-notice-file" { print $1 " (" $3 ")" }' \
  .akku/list > other.txt
[ ! -s other.txt ] ||
  fail "$package installs what is no R6RS library of src/ nor a legal notice (.akkuignore must list site, tests and vendor): $(head -n 5 other.txt | tr '\n' ' ')"
awk -F '\t' -v p="$package" '$2 == p && $3 == "legal-notice-file" { print $1 }' .akku/list > notices.txt
grep -q '/LICENSE$' notices.txt || fail "$package does not install its LICENSE"
awk -F '\t' -v p="$package" '$2 == p && $3 == "r6rs-library" { print $1 }' .akku/list |
  LC_ALL=C sort > installed.txt
site=$(awk '/^\.akku\/lib\/site\// { sub("^\\.akku/lib/", ""); printf "%s%s", sep, $0; sep = " " }' installed.txt)
[ -z "$site" ] ||
  fail "$package installs the docs site's libraries ($site): .akkuignore must list site"
(cd "$pkg" && find src -name '*.sls' -type f) | LC_ALL=C sort > sources.txt
[ -s sources.txt ] || fail "the archive holds no .sls file under src/"
: > matched.txt
: > extra.txt
while IFS= read -r lib; do
  found=
  while IFS= read -r src; do
    if cmp -s "$lib" "$pkg/$src"; then found=$src; break; fi
  done < sources.txt
  if [ -n "$found" ]; then echo "$found" >> matched.txt; else echo "${lib#.akku/lib/}" >> extra.txt; fi
done < installed.txt
LC_ALL=C sort -u matched.txt | LC_ALL=C comm -23 sources.txt - > missing.txt
[ ! -s extra.txt ] ||
  fail "$package installs libraries that are no file of src/ (.akkuignore must list vendor): $(head -n 5 extra.txt | tr '\n' ' ')"
[ ! -s missing.txt ] ||
  fail "$package does not install these files of src/: $(tr '\n' ' ' < missing.txt)"

# 2. A consumer imports the three libraries with only Akku's library path.
cat > consumer.sps <<'SCHEME'
(import (rnrs) (curl) (curl unsupported) (http-client))
(write (list (curl-url-part "http://akku.example:8080/a" 'port)
             (curl-request?
              (curl-request-with-options
               (make-curl-request "http://akku.example/") '()))
             (http-retry? (make-http-retry))))
(newline)
SCHEME
# The single quotes are deliberate: $0 is expanded by the inner shell.
# shellcheck disable=SC2016
out=$(env -u CHEZSCHEMELIBDIRS -u CHEZSCHEMELIBEXTS -u R6RS_PATH -u R7RS_PATH \
        sh -c '. .akku/bin/activate && exec "$0" --program consumer.sps' "$CHEZ" 2>&1) ||
  fail "consumer.sps failed with Akku's library path: $out"
[ "$out" = '(8080 #t #t)' ] ||
  fail "consumer.sps printed '$out', not '(8080 #t #t)'"

# What tests/check-akku.sh reads as proof that this half ran to its end.
echo "check-akku-install: passed" > "$work/passed"
echo "check-akku: ok: no records in the archive, src/'s $(wc -l < sources.txt | tr -d ' ') libraries and its legal notices installed and nothing else, and a consumer called (curl), (curl unsupported) and (http-client)"
