# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-138-great-keinplatz/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-138-great-keinplatz/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#138 &middot; 2026-12-08</div>'
    '<div class="t">아서 코넌 도일 「케이플라츠의 대실험」(The Great Keinplatz Experiment, 1885)</div>'
    '<div class="cap">도일의 코미디 SF — 영혼-육체 분리를 이십 년 연구한 노교수 폰 바움가르텐이 딸 엘리제를 조건으로 난봉꾼 학생 프리츠를 피험자 삼아 강당에서 두 영혼의 외부 만남을 공개 시연한다: 밤 골목의 흥정 「실험 몸은 내가 빌리지 — 대신, 엘리제를!」, 서른네 번의 최면 회상, 4월 4일 강당 집결과 유리공 응시, 한 시간의 두 조각상(무음 칸) · 각성 소동부터 몸과 영혼이 정반대 — 노인 몸은 술집에서 「오늘은 — 내가, 쏜다!」 난장을 벌이고, 청년 몸은 「뇌동맥 중막의 — 답을, 찾았네」라다 무안당하고, 엘리제의 돌진 포옹에 수조로 박히는 대참사 스플래시(무음 칸) · 진창길 대면 「난 바움가르텐 교수다 — 자네 얼굴이, 익은데」「웃기시네 — 그 시계줄은, 내 건데!」, 빗물 웅덩이에 비친 젊은 얼굴의 인지 반전 「하느님 — 영혼이, 몸을 바꿨다!」, 유리공 재실험으로 길가에 다시 앉는 두 조각상(1페이지 강당 구도의 결말 환형 · 무음 칸), 그리고 진창 한복판 기쁨의 춤 「나는 — 다시, 나다!」「이론은 — 증명되었군!」 「아무도 — 믿지 않았지만」</div>'
    '<img loading="lazy" src="episodes/sf-daily-138-great-keinplatz/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#138 &middot;' not in html, 'index already has #138 card'
markers = ['<div class="ep"><div class="no">#137', '<div class="ep"><div class="no">#136']
marker = None
for m in markers:
    if html.count(m) == 1:
        marker = m
        break
assert marker, 'no insertion marker found'
html2 = html.replace(marker, card + NL + marker, 1)

import re
m = re.search('최신 <b>#([0-9]+)</b>', html2)
assert m, 'stats marker not found'
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#138</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#138 &middot;' in chk and '최신 <b>#138</b>' in chk
print('index.html: #138 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep138-readme-line.txt', encoding='utf-8').read().strip()
assert '#138 2026-12-08' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#138 2026-12-08' not in rdm, 'README already has #138'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#138 2026-12-08' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #138 history appended')
print('PUBLISH_EDIT_OK')