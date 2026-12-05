#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep122-gate.status)
if [ "$GATE" != "EP122_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/scroll122.py
echo '2/5 scroll built'

python3 .work/publish122.py
echo '3/5 index/README edited'

cp .work/prompt-ep122-p1.txt prompt-ep122-p1.txt
cp .work/prompt-ep122-p2.txt prompt-ep122-p2.txt
cp .work/prompt-ep122-p3.txt prompt-ep122-p3.txt
cp .work/ep122-script.json ep122-script.json
cp .work/run-ep122-gen.sh run-ep122-gen.sh
cp .work/ep122-gate-prompt.txt ep122-gate-prompt.txt
cp .work/run-ep122-gate.sh run-ep122-gate.sh
cp .work/scroll122.py scroll122.py
cp .work/publish122.py publish122.py
cp .work/finalize122.sh finalize122.sh

git add episodes/sf-daily-122-wondersmith/page-01.png episodes/sf-daily-122-wondersmith/page-02.png episodes/sf-daily-122-wondersmith/page-03.png episodes/sf-daily-122-wondersmith/scroll.png index.html README.md ep122-script.json run-ep122-gen.sh ep122-gate-prompt.txt run-ep122-gate.sh scroll122.py publish122.py finalize122.sh
git commit -m "SF 데일리 #122 피츠-제임스 오브라이언 「원더스미스」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '4/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-122-wondersmith/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
