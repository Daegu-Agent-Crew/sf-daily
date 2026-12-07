#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep133-gate.status .work/ep133-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep133-gate-prompt.txt)" -i episodes/sf-daily-133-maitre-zacharius/page-01.png -i episodes/sf-daily-133-maitre-zacharius/page-02.png -i episodes/sf-daily-133-maitre-zacharius/page-03.png > .work/ep133-gate.log 2>&1
echo "EXIT:$?" >> .work/ep133-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep133-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep133-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP133_GATE_PASS' > .work/ep133-gate.status
else
  echo 'EP133_GATE_FAIL' > .work/ep133-gate.status
fi