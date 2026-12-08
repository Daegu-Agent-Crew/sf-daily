#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep139-gate.status)
if [ "$GATE" != "EP139_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 publish139.py
echo '2/4 scroll built + index/README edited'

cp .work/ep139-gate-prompt.txt ep139-gate-prompt.txt
cp .work/ep139-gate.log ep139-gate.log
cp .work/run-ep139-gate.sh run-ep139-gate.sh
cp .work/ep139-readme-line.txt ep139-readme-line.txt
cp .work/ep139-surgery-prompt.txt ep139-surgery-prompt.txt
cp .work/ep139-surgery.log ep139-surgery.log
cp .work/run-ep139-surgery.sh run-ep139-surgery.sh
cp .work/ep139-surgery2-prompt.txt ep139-surgery2-prompt.txt
cp .work/ep139-surgery2.log ep139-surgery2.log
cp .work/run-ep139-surgery2.sh run-ep139-surgery2.sh
cp run-ep139-finalize.sh run-ep139-finalize.sh 2>/dev/null || true
echo 'copied'

git add episodes/sf-daily-139-scheherazade/page-01.png episodes/sf-daily-139-scheherazade/page-02.png episodes/sf-daily-139-scheherazade/page-03.png episodes/sf-daily-139-scheherazade/scroll.png index.html README.md ep139-gate-prompt.txt ep139-gate.log run-ep139-gate.sh ep139-readme-line.txt ep139-surgery-prompt.txt ep139-surgery.log run-ep139-surgery.sh ep139-surgery2-prompt.txt ep139-surgery2.log run-ep139-surgery2.sh run-ep139-finalize.sh run-ep139-gen.sh publish139.py
git commit -m "SF 데일리 #139 에드거 앨런 포 「천이밤째의 이야기」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 3차 PASS — 12:30 실행분 선정·생성, 14:30 게이트 FAIL, 16:30 실행분 풍선·띄어쓰기 PIL 수술 후 발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-139-scheherazade/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
