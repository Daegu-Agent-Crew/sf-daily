#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep144-gate.status .work/ep144-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep144-gate-prompt.txt)" -i episodes/sf-daily-144-call-of-cthulhu/page-01.png -i episodes/sf-daily-144-call-of-cthulhu/page-02.png -i episodes/sf-daily-144-call-of-cthulhu/page-03.png > .work/ep144-gate.log 2>&1
echo "EXIT:$?" >> .work/ep144-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep144-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep144-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP144_GATE_PASS' > .work/ep144-gate.status
else
  echo 'EP144_GATE_FAIL' > .work/ep144-gate.status
fi
cat .work/ep144-gate.status
