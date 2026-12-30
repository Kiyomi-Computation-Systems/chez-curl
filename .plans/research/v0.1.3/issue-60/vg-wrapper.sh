#!/bin/sh
# Issue #60's probe: the gate's Valgrind, but following children. Each
# process logs to build/probe60/logs/SUITE.PID.valgrind. No error exit code:
# a child's status stays its own, and the logs are read afterwards.
set -eu
n=$#
i=0
suite=
while [ $i -lt $n ]; do
  a=$1; shift; i=$((i + 1))
  case $a in
    --log-file=*) suite=$(basename "${a#--log-file=}" .valgrind)
                  set -- "$@" "--log-file=build/probe60/logs/$suite.%p.valgrind" ;;
    --error-exitcode=*) ;;
    *) set -- "$@" "$a" ;;
  esac
done
[ -n "$suite" ] || exec valgrind "$@"
mkdir -p build/probe60/logs
exec valgrind --trace-children=yes \
  '--trace-children-skip=*/node,*/openssl,*/gcc,*/cc1,*/as,*/ld,*/collect2' "$@"
