#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep137-gate.status)
if [ "$GATE" != "EP137_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 publish137.py
echo '2/4 scroll built + index/README edited'

cp .work/prompt-ep137-pyecraft-p1.txt prompt-ep137-p1.txt
cp .work/prompt-ep137-pyecraft-p2.txt prompt-ep137-p2.txt
cp .work/prompt-ep137-pyecraft-p3.txt prompt-ep137-p3.txt
cp .work/ep137-gate-prompt.txt ep137-gate-prompt.txt
cp .work/run-ep137-gate.sh run-ep137-gate.sh
cp .work/ep137-readme-line.txt ep137-readme-line.txt
cp .work/ep137-surgery-prompt.txt ep137-surgery-prompt.txt
echo 'copied'

git add episodes/sf-daily-137-the-truth-about-pyecraft/page-01.png episodes/sf-daily-137-the-truth-about-pyecraft/page-02.png episodes/sf-daily-137-the-truth-about-pyecraft/page-03.png episodes/sf-daily-137-the-truth-about-pyecraft/scroll.png index.html README.md run-ep137-gate.sh ep137-gate-prompt.txt ep137-readme-line.txt ep137-surgery-prompt.txt prompt-ep137-p1.txt prompt-ep137-p2.txt prompt-ep137-p3.txt
git commit -m "SF 데일리 #137 H.G. 웰스 「파이크래프트의 진실」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS — 06:30 실행분 생성·08:30 실행분 수술 후 발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-137-the-truth-about-pyecraft/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
