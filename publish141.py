# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-141-heideggers-experiment/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-141-heideggers-experiment/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#141 &middot; 2026-12-08</div>'
    '<div class="t">나다니엘 호손 「하이데거 박사의 실험」(Dr. Heidegger\'s Experiment, 1837)</div>'
    '<div class="cap">호손이 1837년에 발표한 젊음의 샘 이야기 — 늙은 하이데거 박사가 파산 상인·통풍 대령·몰락 정치인·한때의 미인 네 명을 서재로 불러, 마법책에서 꺼낸 55년 전 마른 장미가 젊음의 샘 물에 다시 피는 것을 보여준 뒤 샴페인 잔에 물을 따른다. 첫잔에 홍조, 둘째 잔에 중년의 난장(고래 썰매 얼음 수출·국민의 권리 연설), 셋째 잔에 청춘 만세 — 그러나 거울만은 여전히 늙은이를 비추었고, 한 부인을 두고 벌인 난투에 테이블은 뒤집히고 꽃병은 산산조각, 젖은 나비만 되살아 박사의 백발 위에 앉는다. 물이 마르자 네 사람은 다시 늙고, 박사는 눈앞에 다시 마르는 장미에 입 맞추며 시들어도 이대로가 좋다 말하지만 — 네 사람은 지팡이를 집어 들고 플로리다의 샘을 찾아 새벽에도 정오에도 밤에도 마시러 떠난다 (젊음의 환영 풍자 SF의 원전)</div>'
    '<img loading="lazy" src="episodes/sf-daily-141-heideggers-experiment/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#141 &middot;' not in html, 'index already has #141 card'
markers = ['<div class="ep"><div class="no">#140', '<div class="ep"><div class="no">#139']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#141</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#141 &middot;' in chk and '최신 <b>#141</b>' in chk
print('index.html: #141 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep141-readme-line.txt', encoding='utf-8').read().strip()
assert '#141 2026-12-08' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#141 2026-12-08' not in rdm, 'README already has #141'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#141 2026-12-08' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #141 history appended')
print('PUBLISH_EDIT_OK')