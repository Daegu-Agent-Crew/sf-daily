#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep144-gate.status)
if [ "$GATE" != "EP144_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 .work/publish144.py
echo '2/4 scroll built + index/README edited'

cp .work/ep144-gate-prompt.txt ep144-gate-prompt.txt
cp .work/ep144-gate.log ep144-gate.log
cp .work/run-ep144-gate.sh run-ep144-gate.sh
cp .work/ep144-readme-line.txt ep144-readme-line.txt
cp .work/run-ep144-gen.sh run-ep144-gen.sh
cp .work/publish144.py publish144.py
cp .work/run-ep144-finalize.sh run-ep144-finalize.sh
echo 'copied'

git add episodes/sf-daily-144-call-of-cthulhu/page-01.png episodes/sf-daily-144-call-of-cthulhu/page-02.png episodes/sf-daily-144-call-of-cthulhu/page-03.png episodes/sf-daily-144-call-of-cthulhu/scroll.png index.html README.md ep144-gate-prompt.txt ep144-gate.log run-ep144-gate.sh ep144-readme-line.txt run-ep144-gen.sh run-ep144-finalize.sh publish144.py
git commit -m "SF 데일리 #144 H.P. 러브크래프트 「크툴루의 부름」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 1차 PASS — 02:30 실행분 #143 발행 마무리 + #144 선정·생성 후 게이트 중단, 04:30 실행분 게이트·발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-144-call-of-cthulhu/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
