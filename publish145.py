# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-145-the-lost-room/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-145-the-lost-room/scroll.png', optimize=True)
print('scroll.png:', canvas.width, 'x', canvas.height)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#145 &middot; 2026-12-09</div>'
    '<div class="t">피츠-제임스 오브라이언 「잃어버린 방」(The Lost Room, 1858)</div>'
    '<div class="cap">1858년 하퍼스 매거진에 발표된 현실 해체 SF의 원점. 무더운 여름밤 자기 방의 물건을 하나씩 세며 세상 전부를 확신하던 신사가 — 정원 어둠 속 낯선 사내의 경고, 불바다처럼 밝아진 방 안의 연회, 닮은 다른 것으로 바뀐 가구들, 그리고 주사위 두 개를 지나 자기 방을 영원히 잃는다. 방이 내 것이 아니었다는 순간, 세계 전체가 낯설어진다 — 필립 K. 딕이 물려받은 상실의 원점.</div>'
    '<img loading="lazy" src="episodes/sf-daily-145-the-lost-room/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#145 &middot;' not in html, 'index already has #145 card'
markers = ['<div class="ep"><div class="no">#144', '<div class="ep"><div class="no">#143']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#145</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#145 &middot;' in chk and '최신 <b>#145</b>' in chk
print('index.html: #145 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep145-readme-line.txt', encoding='utf-8').read().strip()
assert '#145 2026-12-09' in line, 'readme line missing #145 marker'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#145 2026-12-09' not in rdm, 'readme already has #145'
io.open(rdm_path, 'a', encoding='utf-8').write(NL + line + NL)
chk = io.open(rdm_path, encoding='utf-8').read()
assert '#145 2026-12-09' in chk
print('README.md: #145 line appended')
