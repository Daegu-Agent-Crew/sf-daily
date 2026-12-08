#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep142-gate.status)
if [ "$GATE" != "EP142_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 .work/publish142.py
echo '2/4 scroll built + index/README edited'

cp .work/ep142-gate-prompt.txt ep142-gate-prompt.txt
cp .work/ep142-surgery-p2-prompt.txt ep142-surgery-p2-prompt.txt
cp .work/ep142-surgery-p3-prompt.txt ep142-surgery-p3-prompt.txt
cp .work/run-ep142-surgery.sh run-ep142-surgery.sh
cp .work/codex-ep142-surgery-p2.log codex-ep142-surgery-p2.log
cp .work/codex-ep142-surgery-p3.log codex-ep142-surgery-p3.log
cp .work/ep142-gate.log ep142-gate.log
cp .work/run-ep142-gate.sh run-ep142-gate.sh
cp .work/ep142-readme-line.txt ep142-readme-line.txt
cp .work/run-ep142-gen.sh run-ep142-gen.sh
cp .work/publish142.py publish142.py
cp .work/run-ep142-finalize.sh run-ep142-finalize.sh
echo 'copied'

git add episodes/sf-daily-142-carnival-of-crime/page-01.png episodes/sf-daily-142-carnival-of-crime/page-02.png episodes/sf-daily-142-carnival-of-crime/page-03.png episodes/sf-daily-142-carnival-of-crime/scroll.png index.html README.md ep142-gate-prompt.txt ep142-gate.log run-ep142-gate.sh ep142-readme-line.txt run-ep142-gen.sh run-ep142-finalize.sh publish142.py run-ep142-surgery.sh ep142-surgery-p2-prompt.txt ep142-surgery-p3-prompt.txt codex-ep142-surgery-p2.log codex-ep142-surgery-p3.log
git commit -m "SF 데일리 #142 마크 트웨인 「코네티컷의 범죄 카니발」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 — 20:30 실행분 선정·생성, 22:30 게이트 FAIL → 00:30 실행분 PIL 수술(오탈자·체크 수) 후 재게이트 PASS·발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-142-carnival-of-crime/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
