#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep129-gate.status .work/ep129-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep129-gate-prompt.txt)" -i episodes/sf-daily-129-thames-valley-catastrophe/page-01.png -i episodes/sf-daily-129-thames-valley-catastrophe/page-02.png -i episodes/sf-daily-129-thames-valley-catastrophe/page-03.png > .work/ep129-gate.log 2>&1
echo "EXIT:$?" >> .work/ep129-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep129-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep129-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP129_GATE_PASS' > .work/ep129-gate.status
else
  echo 'EP129_GATE_FAIL' > .work/ep129-gate.status
fi
