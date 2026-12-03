#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep113-gate.status)
if [ "$GATE" != "EP113_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo "1/5 gate PASS confirmed"

python3 .work/scroll113.py
echo "2/5 scroll built"

python3 .work/publish113.py
echo "3/5 index/README edited"

git add episodes/sf-daily-113-davidsons-eyes/page-01.png episodes/sf-daily-113-davidsons-eyes/page-02.png episodes/sf-daily-113-davidsons-eyes/page-03.png episodes/sf-daily-113-davidsons-eyes/scroll.png index.html README.md ep113-p1.txt ep113-p2.txt ep113-p3.txt run-ep113.sh run-ep113-gate.sh finalize113.sh
git commit -m "SF 데일리 #113 H.G. 웰스 「데이비슨의 눈」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo "4/5 pushed"

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-113-davidsons-eyes/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
