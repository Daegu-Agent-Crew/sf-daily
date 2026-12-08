# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-143-peter-schlemihl/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-143-peter-schlemihl/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#143 &middot; 2026-12-09</div>'
    '<div class="t">아델베르트 폰 샤미소 「그림자를 판 사나이」(Peter Schlemihl, 1814)</div>'
    '<div class="cap">회색 사내에게 그림자를 팔아 마르지 않는 금화 지갑을 얻은 청년 — 세상은 금을 사랑했지만 발밑의 빈자리를 본 순간 그를 버렸다. 두 번째 제안(그림자와 바꾼 영혼의 피 서명)을 거절하고 그늘길로 사라진 그는 시골 장에서 산 낡은 부츠의 초자연적 도약으로 지구를 걸어 측량하며, 노년의 동굴에서 샤미소에게 편지를 쓴다 — 먼저 그대의 그림자를, 그다음으로 그대의 돈을</div>'
    '<img loading="lazy" src="episodes/sf-daily-143-peter-schlemihl/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#143 &middot;' not in html, 'index already has #143 card'
markers = ['<div class="ep"><div class="no">#142', '<div class="ep"><div class="no">#141']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#143</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#143 &middot;' in chk and '최신 <b>#143</b>' in chk
print('index.html: #143 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep143-readme-line.txt', encoding='utf-8').read().strip()
assert '#143 2026-12-09' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#143 2026-12-09' not in rdm, 'README already has #143'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#143 2026-12-09' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #143 history appended')
print('PUBLISH_EDIT_OK')
