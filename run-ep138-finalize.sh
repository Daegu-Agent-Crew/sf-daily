#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep138-gate.status)
if [ "$GATE" != "EP138_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 publish138.py
echo '2/4 scroll built + index/README edited'

cp .work/ep138-gate-prompt.txt ep138-gate-prompt.txt
cp .work/ep138-gate.log ep138-gate.log
cp .work/run-ep138-gate.sh run-ep138-gate.sh
cp .work/ep138-readme-line.txt ep138-readme-line.txt
echo 'copied'

git add episodes/sf-daily-138-great-keinplatz/page-01.png episodes/sf-daily-138-great-keinplatz/page-02.png episodes/sf-daily-138-great-keinplatz/page-03.png episodes/sf-daily-138-great-keinplatz/scroll.png index.html README.md ep138-gate-prompt.txt ep138-gate.log run-ep138-gate.sh ep138-readme-line.txt run-ep138-finalize.sh run-ep138-gen.sh publish138.py
git commit -m "SF 데일리 #138 아서 코넌 도일 「케이플라츠의 대실험」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS — 08:30 실행분 1페이지 생성·10:30 실행분 완성 발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-138-great-keinplatz/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"