#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep111-gate.status)
if [ "$GATE" != "EP111_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo "1/5 gate PASS confirmed"

python3 .work/scroll111.py
echo "2/5 scroll built"

python3 .work/publish111.py
echo "3/5 index/README edited"

cp .work/ep111-prompt.txt ep111-prompt.txt
cp .work/ep111-script.json ep111-script.json
cp .work/run-ep111.sh run-ep111.sh
cp .work/run-ep111-gate.sh run-ep111-gate.sh
cp .work/ep111-p3fix-prompt.txt ep111-p3fix-prompt.txt
cp .work/finalize111.sh finalize111.sh

git add episodes/sf-daily-111-the-damned-thing/page-01.png episodes/sf-daily-111-the-damned-thing/page-02.png episodes/sf-daily-111-the-damned-thing/page-03.png episodes/sf-daily-111-the-damned-thing/scroll.png index.html README.md ep111-prompt.txt ep111-script.json run-ep111.sh run-ep111-gate.sh ep111-p3fix-prompt.txt finalize111.sh
git commit -m "SF 데일리 #111 앰브로즈 비어스 「저주받은 것」 3페이지 발행 (말풍선 B안, 1페이지 재생성·3페이지 echo 박스 반투명 수술 후 재게이트 PASS)"
git push origin main
echo "4/5 pushed"

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-111-the-damned-thing/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"