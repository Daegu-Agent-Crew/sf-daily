#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep109-p1-fixed.png .work/ep109-p3-fixed.png .work/patch109.status
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/patch109-prompt.txt)" > .work/patch109.log 2>&1
echo "EXIT:$?" >> .work/patch109.log
if [ -s .work/ep109-p1-fixed.png ] && [ -s .work/ep109-p3-fixed.png ]; then
  echo 'EP109_PATCH_DONE' > .work/patch109.status
else
  echo 'EP109_PATCH_FAIL' > .work/patch109.status
fi
cat .work/patch109.status