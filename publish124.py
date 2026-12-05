# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#124 &middot; 2026-12-05</div>'
    '<div class="t">윌리엄 모리스 「어디에도 없는 곳에서 온 소식」(News from Nowhere, 1890)</div>'
    '<div class="cap">윌리엄 모리스가 1890년에 발표한 영국 유토피아 SF의 고전 — 기름처럼 검던 겨울 템스강을 창밖에 두고 잠든 사회주의 토론 회의의 밤: 깨어난 아침 강은 수정처럼 맑고 사공은 물이 맑다는 말 자체를 이해하지 못하며, 공장은 헐려 덩쿨 절벽이 되고 임금이라는 낱말은 사라진 세계(노동의 보수는 삶)에서 트라팔가 광장의 자리엔 살구나무 과수원이, 국회의사당은 분뇨 시장이 되어 있다 — 썩음 중에도 똥은 최악이 아니라는 말과 함께; 그러나 낯선 여름의 끝에서 웃는 얼굴들은 더는 그를 보지 못하고, 누더기 걸인과 유년의 검은 구름이 그를 잿빛 1890년 해머스미스의 침실로 되돌려 놓는다 — 다른 이들도 그가 본 것을 볼 수 있다면, 그것은 꿈이 아니라 환영이라 불려도 좋을 것이다</div>'
    '<img loading="lazy" src="episodes/sf-daily-124-news-from-nowhere/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#124 &middot;' not in html, 'index already has #124 card'
marker = '<div class="ep"><div class="no">#123'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#123</b></span>'
new_stats = '<span>최신 <b>#124</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#124 &middot;' in chk and '최신 <b>#124</b>' in chk
print('index.html: #124 card inserted before #123, stats updated')

rdm_line = io.open(base + '/.work/ep124-readme-line.txt', encoding='utf-8').read().strip()
assert '#124 2026-12-05' in rdm_line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#124 2026-12-05' not in rdm, 'README already has #124'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#124' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #124 history appended')
print('PUBLISH_EDIT_OK')