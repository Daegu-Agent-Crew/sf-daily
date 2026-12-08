#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep141-gate.status)
if [ "$GATE" != "EP141_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 .work/publish141.py
echo '2/4 scroll built + index/README edited'

cp .work/ep141-gate-prompt.txt ep141-gate-prompt.txt
cp .work/ep141-gate.log ep141-gate.log
cp .work/run-ep141-gate.sh run-ep141-gate.sh
cp .work/ep141-readme-line.txt ep141-readme-line.txt
cp .work/run-ep141-gen.sh run-ep141-gen.sh
cp .work/publish141.py publish141.py
cp .work/run-ep141-finalize.sh run-ep141-finalize.sh
cp .work/prompt-ep141-p2-v2.txt prompt-ep141-p2-v2.txt
cp .work/run-ep141-p2regen.sh run-ep141-p2regen.sh
cp .work/codex-ep141-p2v2.log codex-ep141-p2v2.log
echo 'copied'

git add episodes/sf-daily-141-heideggers-experiment/page-01.png episodes/sf-daily-141-heideggers-experiment/page-02.png run-ep141-p2regen.sh episodes/sf-daily-141-heideggers-experiment/page-03.png episodes/sf-daily-141-heideggers-experiment/scroll.png index.html README.md ep141-gate-prompt.txt ep141-gate.log run-ep141-gate.sh ep141-readme-line.txt run-ep141-gen.sh run-ep141-finalize.sh publish141.py
git commit -m "SF 데일리 #141 나다니엘 호손 「하이데거 박사의 실험」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS — 18:30 실행분 선정·생성, 19:00 실행분 게이트 1차 FAIL → page-2 화자 꼬리·박사 비음용 수정 재생성 후 2차 PASS·발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-141-heideggers-experiment/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"