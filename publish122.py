# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#122 &middot; 2026-12-05</div>'
    '<div class="t">피츠-제임스 오브라이언 「원더스미스」(The Wondersmith, 1859)</div>'
    '<div class="cap">피츠-제임스 오브라이언이 1859년에 발표한 세계 최초의 기계 반란 SF — 눈 내리는 뉴욕 뒷골목 골로시 가게, 인형 장인 「원더스미스」 히페와 집시 동료들은 검은 병에 담긴 악령의 영혼을 나무 인형에 불어넣어 아이들 장난감으로 팔고 섣달 그믐밤 잠자는 아이들을 찌르려는 음모를 꾸미는데: 영혼의 병이 흔들의자에서 떨어져 깨지는 순간, 일어선 인형 군단이 겨눈 바늘 칼의 방향은 창조주들이었다 — 창조주가 창조물에게 산 제물이 되는 밤, 벽난로 구멍으로 목에 칼을 맨 원숭이가 내려와 시인을 구하고, 새벽 잿더미의 그을린 인형 극장 앞을 오르간 소녀와 곱추 시인이 걸어간다</div>'
    '<img loading="lazy" src="episodes/sf-daily-122-wondersmith/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#122 &middot;' not in html, 'index already has #122 card'
marker = '<div class="ep"><div class="no">#121'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#121</b></span>'
new_stats = '<span>최신 <b>#122</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#122 &middot;' in chk and '최신 <b>#122</b>' in chk
print('index.html: #122 card inserted before #121, stats updated')

rdm_line = io.open(base + '/.work/ep122-readme-line.txt', encoding='utf-8').read().strip()
assert '#122 2026-12-05' in rdm_line, 'readme line missing tag'
assert 'RUN_LOG_PLACEHOLDER' not in rdm_line, 'README line still has RUN_LOG_PLACEHOLDER - fill run history first'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#122 2026-12-05' not in rdm, 'README already has #122'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#122' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #122 history appended')
print('PUBLISH_EDIT_OK')
