#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep141-gate.status .work/ep141-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep141-gate-prompt.txt)" -i episodes/sf-daily-141-heideggers-experiment/page-01.png -i episodes/sf-daily-141-heideggers-experiment/page-02.png -i episodes/sf-daily-141-heideggers-experiment/page-03.png > .work/ep141-gate.log 2>&1
echo "EXIT:$?" >> .work/ep141-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep141-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep141-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP141_GATE_PASS' > .work/ep141-gate.status
else
  echo 'EP141_GATE_FAIL' > .work/ep141-gate.status
fi
cat .work/ep141-gate.status