# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-144-call-of-cthulhu/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-144-call-of-cthulhu/scroll.png', optimize=True)
print('scroll.png:', canvas.width, 'x', canvas.height)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#144 &middot; 2026-12-09</div>'
    '<div class="t">H.P. 러브크래프트 「크툴루의 부름」(The Call of Cthulhu, 1928)</div>'
    '<div class="cap">러브크래프트가 1926년에 쓰고 1928년에 발표한 코즈믹 호러의 원점. 1925년 3월 세계의 예술가들이 같은 꿈을 꾸고, 조각가는 잠결에 문어 머리 형상을 빚는다 — 늪의 밀교 찬트, 요한슨의 항해일지, 지도에 없는 어긋난 섬과 거대 석문까지, 흩어진 증언이 하나의 그림이 되어간다. 꿈은 텔레파시였고, 죽음은 수면이었을 뿐.</div>'
    '<img loading="lazy" src="episodes/sf-daily-144-call-of-cthulhu/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#144 &middot;' not in html, 'index already has #144 card'
markers = ['<div class="ep"><div class="no">#143', '<div class="ep"><div class="no">#142']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#144</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#144 &middot;' in chk and '최신 <b>#144</b>' in chk
print('index.html: #144 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep144-readme-line.txt', encoding='utf-8').read().strip()
assert '#144 2026-12-09' in line, 'readme line missing #144 marker'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#144 2026-12-09' not in rdm, 'readme already has #144'
io.open(rdm_path, 'a', encoding='utf-8').write(NL + line + NL)
chk = io.open(rdm_path, encoding='utf-8').read()
assert '#144 2026-12-09' in chk
print('README.md: #144 line appended')
