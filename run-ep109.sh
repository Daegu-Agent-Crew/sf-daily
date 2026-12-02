#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep109-p1.png .work/ep109-p2.png .work/ep109-p3.png .work/ep109.status
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep109-prompt.txt)" > .work/ep109-run.log 2>&1
echo "EXIT:$?" >> .work/ep109-run.log
python3 .work/validate109.py >> .work/ep109-run.log 2>&1
echo 'EP109_GEN_DONE' > .work/ep109.status