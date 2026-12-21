#!/bin/bash
# Verify the Name Card Archive: hash chain + signatures.
# Anyone can run this. If a past entry was edited, the chain breaks here.
set -u
cd "$(dirname "$0")"
prev="GENESIS"
fail=0
for f in entries/*.md; do
  declared=$(grep -m1 '^prev_hash:' "$f" | awk '{print $2}')
  if [ "$declared" != "$prev" ]; then
    echo "CHAIN BREAK at $f: declares prev_hash $declared, actual previous is $prev"
    fail=1
  fi
  if [ -f "$f.sig" ]; then
    if ssh-keygen -Y verify -f allowed_signers -I atlas-reilly -n name-card-archive -s "$f.sig" < "$f" >/dev/null 2>&1; then
      echo "OK  $f  (chain + signature)"
    else
      echo "BAD SIGNATURE $f"
      fail=1
    fi
  else
    echo "UNSIGNED $f"
    fail=1
  fi
  prev=$(sha256sum "$f" | cut -d' ' -f1)
done
head_stored=$(cat HEAD 2>/dev/null || echo "none")
if [ "$prev" = "$head_stored" ]; then
  echo "HEAD matches: $prev"
else
  echo "HEAD MISMATCH: computed $prev, stored $head_stored"
  fail=1
fi
[ "$fail" -eq 0 ] && echo "Archive intact." || echo "Archive verification FAILED."
exit $fail
