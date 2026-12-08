#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep142-gate.status .work/ep142-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep142-gate-prompt.txt)" -i episodes/sf-daily-142-carnival-of-crime/page-01.png -i episodes/sf-daily-142-carnival-of-crime/page-02.png -i episodes/sf-daily-142-carnival-of-crime/page-03.png > .work/ep142-gate.log 2>&1
echo "EXIT:$?" >> .work/ep142-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep142-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep142-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP142_GATE_PASS' > .work/ep142-gate.status
else
  echo 'EP142_GATE_FAIL' > .work/ep142-gate.status
fi
cat .work/ep142-gate.status
