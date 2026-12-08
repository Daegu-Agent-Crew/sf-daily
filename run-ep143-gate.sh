#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep143-gate.status .work/ep143-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep143-gate-prompt.txt)" -i episodes/sf-daily-143-peter-schlemihl/page-01.png -i episodes/sf-daily-143-peter-schlemihl/page-02.png -i episodes/sf-daily-143-peter-schlemihl/page-03.png > .work/ep143-gate.log 2>&1
echo "EXIT:$?" >> .work/ep143-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep143-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^[*]*[*]*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep143-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP143_GATE_PASS' > .work/ep143-gate.status
else
  echo 'EP143_GATE_FAIL' > .work/ep143-gate.status
fi
cat .work/ep143-gate.status
