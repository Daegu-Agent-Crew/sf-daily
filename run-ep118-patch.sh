#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep118-patch.status
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep118-patch-prompt.txt)" > .work/ep118-patch.log 2>&1
echo "EXIT:$?" >> .work/ep118-patch.log
if grep -q 'PATCH_OK' .work/ep118-patch.log; then
  echo 'EP118_PATCH_OK' > .work/ep118-patch.status
else
  echo 'EP118_PATCH_FAIL' > .work/ep118-patch.status
fi