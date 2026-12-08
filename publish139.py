# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-139-scheherazade/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-139-scheherazade/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#139 &middot; 2026-12-08</div>'
    '<div class="t">에드거 앨런 포 「천이밤째의 이야기」(The Thousand-and-Second Tale of Scheherazade, 1845)</div>'
    '<div class="cap">포가 1845년에 발표한 천일야화 뒷이야기 — 천일 밤 동안 이야기로 처형을 미뤄 온 셰에라자드가 마지막 남은 신바드의 여덟 번째 항해를 꺼낸다: 둥근 바다를 언덕처럼 오르내리는 배짐승, 애벌레가 지어 올린 섬, 칠흑의 강과 눈 없는 물고기, 하늘을 삼키는 산, 이름이 공포인 왕국 — 어느 것도 왕을 놀래지 못하고, 그가 믿은 것은 하늘색 소의 뿔 4백 개로 떠받친 대륙뿐(책에서 본 적 있으니까) — 검은 돌을 먹고 새보다 빨리 달리는 강철 짐승, 털 없는 암탉, 시체를 춤추게 하는 보이지 않는 물까지 전부 거짓이라 불리다가, 부인들이 베개를 넣어 낙타가 된 나라 이야기 끝에 왕의 인내가 끝나고 새벽과 함께 이야기도 끝난다 — 방석 위에 두루마리 하나만 남긴 채 (진짜는 전부 거짓처럼, 거짓만 진짜처럼 들리는 과학과 신념의 풍자)</div>'
    '<img loading="lazy" src="episodes/sf-daily-139-scheherazade/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#139 &middot;' not in html, 'index already has #139 card'
markers = ['<div class="ep"><div class="no">#138', '<div class="ep"><div class="no">#137']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#139</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#139 &middot;' in chk and '최신 <b>#139</b>' in chk
print('index.html: #139 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep139-readme-line.txt', encoding='utf-8').read().strip()
assert '#139 2026-12-08' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#139 2026-12-08' not in rdm, 'README already has #139'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#139 2026-12-08' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #139 history appended')
print('PUBLISH_EDIT_OK')
