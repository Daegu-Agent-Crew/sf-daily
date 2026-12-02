#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep109-gate.status .work/ep109-regate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep109-regate-prompt.txt)" > .work/ep109-regate.log 2>&1
echo "EXIT:$?" >> .work/ep109-regate.log
LAST=$(grep 'VERDICT:' .work/ep109-regate.log | tail -1 | tr -d '*' | sed 's/^ *//')
echo "$LAST" > .work/ep109-regate.verdict
case "$LAST" in
  "VERDICT: PASS"*) echo 'EP109_GATE_PASS' > .work/ep109-gate.status ;;
  *) echo 'EP109_GATE_FAIL' > .work/ep109-gate.status ;;
esac
cat .work/ep109-gate.status