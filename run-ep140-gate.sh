#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep140-gate.status .work/ep140-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep140-gate-prompt.txt)" -i episodes/sf-daily-140-balloon-hoax/page-01.png -i episodes/sf-daily-140-balloon-hoax/page-02.png -i episodes/sf-daily-140-balloon-hoax/page-03.png > .work/ep140-gate.log 2>&1
echo "EXIT:$?" >> .work/ep140-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep140-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep140-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP140_GATE_PASS' > .work/ep140-gate.status
else
  echo 'EP140_GATE_FAIL' > .work/ep140-gate.status
fi
cat .work/ep140-gate.status
