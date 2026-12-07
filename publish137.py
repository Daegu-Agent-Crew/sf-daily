# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-137-the-truth-about-pyecraft/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-137-the-truth-about-pyecraft/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#137 &middot; 2026-12-08</div>'
    '<div class="t">H.G. 웰스 「파이크래프트의 진실」(The Truth About Pyecraft, 1903)</div>'
    '<div class="cap">웰스의 코미디 SF — 살을 빼려던 거구의 클럽 신사 파이크래프트가, 증조할머니가 인도에서 물려준 「무게를 잃는 처방」을 다이어트 약으로 믿고 마신다: 밤의 서재에서 건네진 가죽 처방전 「무게를, 잃는 처방…」, 탁한 연두색 약과 「맛은 — 끔찍하군!」, 급전신 용지의 문구 「하늘에 계신 — 부디 좀 오게」 · 난장된 빈 방(무음 칸)을 지나면 천장 코니스에 등짝을 붙인 파이크래프트 — 「문 좀 닫게! — 여자가 보면, 안 되니까!」, 뽑힌 액자와 다시 튕겨 오르는 몸 「그 처방이 — 너무, 성공했다!」, 그리고 언어의 반전 「자네가 원한 건 — 살을 빼는 것」「그런데 자네는 — 줄곧, 무게라 불렀지」, 마호가니 탁자 밑의 포로 「클럽이 — 그립다고, 포멀린!」 · 거꾸로 산 일상의 다이어그램 「침대는 천장에」「밥상은, 책꽂이 위에」와 하우스키퍼의 무표정 「거꾸로도, 천장이지요」, 백과사전 두 권의 하강 「사전 두 권이면 — 지상으로, 하강!」, 재앙의 한마디 「이봐, 파이크래프트 — 전부, 필요 없어!」 · 납 원판을 꿰맨 속옷과 납장화로 바로 서는 해방의 스플래시 「바로 서는 게 — 이렇게 기쁠 줄이야!」, 붉은 카펫의 클럽 복도 행진, 그리고 1칸과 같은 구도의 클럽 결말 「온 세상에서 — 단 둘만, 안다」「저 신사의 무게가 — 사실상 0이라는 것을」(결말 환형 — 세 번째 버터드 티케이크와 슬금슬금 빠져나가는 내레이터)</div>'
    '<img loading="lazy" src="episodes/sf-daily-137-the-truth-about-pyecraft/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#137 &middot;' not in html, 'index already has #137 card'
markers = ['<div class="ep"><div class="no">#136', '<div class="ep"><div class="no">#135']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#137</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#137 &middot;' in chk and '최신 <b>#137</b>' in chk
print('index.html: #137 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep137-readme-line.txt', encoding='utf-8').read().strip()
assert '#137 2026-12-08' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#137 2026-12-08' not in rdm, 'README already has #137'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#137 2026-12-08' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #137 history appended')
print('PUBLISH_EDIT_OK')