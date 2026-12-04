# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#120 &middot; 2026-12-04</div>'
    '<div class="t">너새니얼 호손 「아름다움을 만드는 장인」(The Artist of the Beautiful, 1844)</div>'
    '<div class="cap">너새니얼 호손이 1844년 발표한 SF 환상단편 — 시계를 고치는 대신 쇠에 영혼을 깃들이는 기계 나비를 만드는 몽상가 시계공 오언 워런드: 마을의 은퇴 시계공은 그를 못미더워하고 애니는 대장장이 댄포스와 결혼하고, 유리종 속 미세기계를 집으려던 늙은이의 손가락 앞의 절규와 은 골무를 들고 돌아온 애니의 방문 끝에 마침내 완성되는 금빛 기계 나비는 첫 비상의 경이를 보여주다 아기의 손에 부서지고 — 그러나 손바닥 위 파편이 다시 맞물려 열린 창밖 석양으로 날아오르고, 그날 밤 마을의 시계들은 아무도 모르게 늦어 있다</div>'
    '<img loading="lazy" src="episodes/sf-daily-120-artist-of-the-beautiful/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#120 &middot;' not in html, 'index already has #120 card'
marker = '<div class="ep"><div class="no">#119'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#119</b></span>'
new_stats = '<span>최신 <b>#120</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#120 &middot;' in chk and '최신 <b>#120</b>' in chk
print('index.html: #120 card inserted before #119, stats updated')

rdm_line = "- #120 2026-12-04: 너새니얼 호손 「아름다움을 만드는 장인」(The Artist of the Beautiful, 1844) — 1844년 집필·1846년 『올드맨스의 이끼』 수록, 시계공이 쇠에 영혼을 넣는 기계 나비를 완성하기까지의 조롱과 파괴·부활을 그린 SF 환상단편 · 시계공의 손이 다루는 것은 — 시계가, 아니었다(1칸 첫 훅 · 등을 돌린 회중시계들), 여섯 달째 저 꼴이야 — 대체 뭘 만드는 건지(2칸 — 아버지, 들려요 가요), 역시 쇠가 진짜다 — 현실이니까(3칸 대장간의 댄포스), 쇠에도 — 영혼을 깃들일 수 있어(4칸 개념 칸 — 그것을, 그는 아름다움이라 불렀다), 그리고 애니는 — 쇠의 팔을 택한다(5칸 결혼), 램프가 꺼져가는 밤의 작업대(6칸 무음 — 절망은 칸 안에), 마을은 다시 그를 칭찬했다 — 종탑 시계처럼, 정확하게(7칸), 만지지 마세요! — 한 번의 압력이 전부를 부숩니다(8칸 — 그 안에 든 게 네 악령이냐, 내가 쫓아줄까?), 고칠 것은 낡은 은 골무 하나(9칸 — 애니의 재방문), 완성된 기계 나비의 첫 비상(10칸 스플래시 무음 — 아크의 시간 정지), 살아 있는 것 같아요 — 혼자서 만들었어요? · 내 망치 한 방이 이 5년보단 쓸모 있지만 · …꼭두각시치고는 그럭저럭(11칸), 아기의 손이 나비를 향해 뻗는다(12칸 — 부서지는 순간 자체는 12→13칸 거터), 부서졌어요… 오언 씨, 정말 미안해요(13칸 결과 칸), 부서진 건 — 껍데기입니다(14칸 인지 반전의 씨앗 · 그 침착함을 아무도 이해하지 못한다), 그리고 — 손 안에서, 날개가 떨리기 시작했다(15칸 파편의 재맞물림), 나— 난다!(16칸 앙각 — 열린 창 밖, 해가 지는 쪽으로), 저게 살아 있다고…? · 아름다워요 · 이거 참… 대단하군(17칸), 그날 밤, 마을의 시계들은 — 아무도 모르게, 늦어 있었다(18칸 결말 환형 — 1칸 회중시계·7칸 종탑 시계 소도구 회수) · 22:30 실행분 원작 선정·대본 설계·3페이지 생성(말풍선 B안) 후 발행 중단, 02:30 실행분 시각 감정 게이트 1차 FAIL(표기 가자요→가요·악망→악령 PIL 교정 완료, 풍선 칸 경계 이탈 잔존), 04:30 실행분 page-02·03 경계 안전 재생성 후 3줄 풍선·17칸 풍선 경계 이탈 지목, 06:30 실행분 3줄 풍선 6개 2줄 재조판·17칸 풍선 칸 내 복원 PIL 수술 후 재게이트 PASS·발행 완료"
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#120 2026-12-04' not in rdm, 'README already has #120'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#120' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #120 history appended')
print('PUBLISH_EDIT_OK')
