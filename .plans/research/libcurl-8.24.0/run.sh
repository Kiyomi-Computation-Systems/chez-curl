#!/bin/sh
# Start the test origin, read its http address, run the probe, stop the origin.
set -u
d=build/probe-cve
mkfifo $d/in.$$ || exit 2
node tests/origin.mjs < $d/in.$$ > $d/origin.$$ 2> $d/origin-err.$$ &
exec 3> $d/in.$$
i=0; until [ -s $d/origin.$$ ] || [ $i -gt 100 ]; do i=$((i+1)); sleep 0.1; done
addr=$(sed -n 's/.*"http":"\([^"]*\)".*/\1/p' $d/origin.$$ | head -1)
echo "origin at $addr"
"$CHEZ" --libdirs src --program $d/eff.sps "$addr"; echo "probe exit $?"
exec 3>&-; wait; rm -f $d/in.$$ $d/origin.$$ $d/origin-err.$$
