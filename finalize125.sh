#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep125-gate.status)
if [ "$GATE" != "EP125_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/scroll125.py
echo '2/5 scroll built'

python3 .work/publish125.py
echo '3/5 index/README edited'

cp .work/prompt-ep125-p1.txt prompt-ep125-p1.txt
cp .work/prompt-ep125-p2.txt prompt-ep125-p2.txt
cp .work/prompt-ep125-p3.txt prompt-ep125-p3.txt
cp .work/ep125-script.json ep125-script.json
cp .work/run-ep125-gen.sh run-ep125-gen.sh
cp .work/ep125-gate-prompt.txt ep125-gate-prompt.txt
cp .work/run-ep125-gate.sh run-ep125-gate.sh
cp .work/scroll125.py scroll125.py
cp .work/publish125.py publish125.py
cp .work/ep125-readme-line.txt ep125-readme-line.txt
cp .work/finalize125.sh finalize125.sh

git add episodes/sf-daily-125-begums-fortune/page-01.png episodes/sf-daily-125-begums-fortune/page-02.png episodes/sf-daily-125-begums-fortune/page-03.png episodes/sf-daily-125-begums-fortune/scroll.png index.html README.md ep125-script.json run-ep125-gen.sh ep125-gate-prompt.txt run-ep125-gate.sh scroll125.py publish125.py ep125-readme-line.txt finalize125.sh
git commit -m "SF 데일리 #125 쥘 베른 「베굼의 유산」 3페이지 발행 (말풍선 B안, 중복 선정 교체 후 시각 감정 게이트 PASS)"
git push origin main
echo '4/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-125-begums-fortune/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
