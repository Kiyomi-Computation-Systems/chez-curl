#!/bin/sh
# akku-publish.sh: akku publish in the fresh clone, through the gpg wrapper. It answers akku's
# question y only when the record akku wrote is byte-equal to the dry run's and names
# (tag "v0.1.3") and the tag's commit; otherwise n, and akku stops before it signs or uploads.
# As it ran, but for SCRATCH and AKKU, which held the run's local paths.
set -u
S=${SCRATCH:?the directory holding akku-pub/, gpgwrap/ and rel013-out/}
C=$S/akku-pub/chez-curl
A=${AKKU:?akku 1.2.0}
REV=bc00761b7ad2cefa100011fe391db96e9c6f5e1f
REC=chez-curl_0.1.3.akku
OUT=${OUT:-$S/rel013-out/publish.txt}
REF=${REF:-$S/rel013-out/record-dry-run.akku}
WRAP=${WRAP:-$S/gpgwrap}
cd "$C" || exit 2
PATH=$WRAP:$PATH; export PATH
[ "$(command -v gpg)" = "$WRAP/gpg" ] || { echo "wrapper not first on PATH"; exit 2; }
[ "$(git rev-parse HEAD)" = "$REV" ] || { echo "HEAD is not the tag's commit"; exit 2; }
[ "$(git rev-parse 'v0.1.3^{}')" = "$REV" ] || { echo "v0.1.3 is not the tag's commit"; exit 2; }
[ -z "$(git status --short --ignored | grep -v "^?? $REC\$")" ] || { echo "clone not clean"; exit 2; }
[ ! -e "$REC.sig" ] && [ ! -e "$REC.key" ] || { echo "a .sig or .key is already there"; exit 2; }
fifo=$S/akku-pub/answer
[ -e "$fifo" ] || mkfifo "$fifo" || exit 2
"$A" publish < "$fifo" > "$OUT" 2>&1 &
pid=$!
exec 3> "$fifo"
i=0
until grep -q 'Submit the files shown above' "$OUT" 2>/dev/null; do
  i=$((i + 1))
  if [ $i -gt 240 ] || ! kill -0 "$pid" 2>/dev/null; then
    echo n >&3; exec 3>&-; wait "$pid"; echo "no question from akku; answered n"; exit 1
  fi
  python3 -I -c 'import time; time.sleep(0.5)'
done
if cmp -s "$REC" "$REF" \
   && grep -qF '(tag "v0.1.3")' "$REC" && grep -qF "\"$REV\")" "$REC"; then
  ans=y
else
  ans=n
fi
echo "$ans" >&3
exec 3>&-
wait "$pid"; st=$?
echo "answered $ans; akku exited $st"
ls -la "$REC" "$REC.sig" "$REC.key" 2>&1
