#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep145-gate.status .work/ep145-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep145-gate-prompt.txt)" -i episodes/sf-daily-145-the-lost-room/page-01.png -i episodes/sf-daily-145-the-lost-room/page-02.png -i episodes/sf-daily-145-the-lost-room/page-03.png > .work/ep145-gate.log 2>&1
echo "EXIT:$?" >> .work/ep145-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep145-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep145-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP145_GATE_PASS' > .work/ep145-gate.status
else
  echo 'EP145_GATE_FAIL' > .work/ep145-gate.status
fi
cat .work/ep145-gate.status
