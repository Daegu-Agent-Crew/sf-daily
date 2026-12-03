#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep111-p1.png .work/ep111-p2.png .work/ep111-p3.png .work/ep111.status
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep111-prompt.txt)" > .work/ep111-run.log 2>&1
echo "EXIT:$?" >> .work/ep111-run.log
python3 .work/validate111.py >> .work/ep111-run.log 2>&1
echo 'EP111_GEN_DONE' > .work/ep111.status