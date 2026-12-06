#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep128-gate.status)
if [ "$GATE" != "EP128_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/publish128.py
echo '2/5 scroll built + index/README edited'

cp .work/prompt-ep128-p1.txt prompt-ep128-p1.txt
cp .work/prompt-ep128-p2.txt prompt-ep128-p2.txt
cp .work/prompt-ep128-p3.txt prompt-ep128-p3.txt
cp .work/run-ep128-gen.sh run-ep128-gen.sh
cp .work/ep128-gate-prompt.txt ep128-gate-prompt.txt
cp .work/run-ep128-gate.sh run-ep128-gate.sh
cp .work/publish128.py publish128.py
cp .work/ep128-readme-line.txt ep128-readme-line.txt
cp .work/finalize128.sh finalize128.sh

git add episodes/sf-daily-128-eiros-and-charmion/page-01.png episodes/sf-daily-128-eiros-and-charmion/page-02.png episodes/sf-daily-128-eiros-and-charmion/page-03.png episodes/sf-daily-128-eiros-and-charmion/scroll.png index.html README.md run-ep128-gen.sh ep128-gate-prompt.txt run-ep128-gate.sh publish128.py ep128-readme-line.txt finalize128.sh
git commit -m "SF 데일리 #128 에드거 앨런 포 「에이로스와 샤미온의 대화」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '3/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-128-eiros-and-charmion/scroll.png")
echo "4/5 raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
