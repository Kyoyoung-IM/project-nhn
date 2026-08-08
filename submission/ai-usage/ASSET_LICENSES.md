# 외부 에셋 및 라이선스

## STUN Tier 3·4 Line Lightning VFX v1

- 종류: 구름 없는 청색·보라색 세로 낙뢰 독립 이펙트 2종
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-09
- 저장 위치: `game/assets/combat_vfx/stun_lane_lightning_blue_v1.png`, `game/assets/combat_vfx/stun_lane_lightning_purple_v1.png`
- 사용 범위: STUN Tier 3·4의 같은 층 전체 낙뢰 연출
- 생성 방식: 기존 프로젝트의 STUN 낙뢰와 사용자 제공 Tier 4 STUN 타워를 각각 화풍·색상 참고자료로 사용해 새 독립 에셋을 생성함
- 후처리: 단색 녹색 크로마키 배경을 로컬 `remove_chroma_key.py`로 제거해 투명 PNG로 변환함
- 제약: 구름·캐릭터·배경·UI·문자·로고·워터마크를 포함하지 않고, 상단 원형 전기 코어에서 낙뢰가 시작되도록 구성함
- 외부 이미지·에셋 직접 포함: 없음

## Enemy Robot Sprite Set

- 종류: 일반·속도·탱크·보스 몬스터용 투명 로봇 스프라이트 4종
- 제공자: 프로젝트 사용자
- 제공일: 2026-08-07
- 저장 위치: `game/assets/enemy/normal1.png`, `game/assets/enemy/spped1.png`, `game/assets/enemy/tank1.png`, `game/assets/enemy/boss1.png`
- 사용 범위: 게임 런타임의 몬스터 본체 그래픽
- 변경 사항: 원본 픽셀은 수정하지 않고 런타임에서 종횡비를 유지한 균일 확대·축소만 적용함
- 출처·라이선스: 사용자 제공, 세부 출처와 배포 이용 조건 미제공. 외부 공개·제출 전에 팀이 사용 권한을 확인해야 함

## Enemy Robot Death Animation Sprite Sheets

- 종류: 일반·속도·탱크·보스 몬스터용 5프레임 사망 애니메이션 시트 4종
- 제공자: 프로젝트 사용자
- 제공일: 2026-08-07
- 저장 위치: `game/assets/enemy/death animation/normal1_death.png`, `game/assets/enemy/death animation/speed1_death.png`, `game/assets/enemy/death animation/tank_death.png`, `game/assets/enemy/death animation/boss1_death.png`
- 사용 범위: 게임 런타임의 몬스터 사망 연출
- 변경 사항: 원본 픽셀은 수정하지 않고 런타임에서 512×512 프레임 단위로 분할해 종횡비를 유지한 균일 배율로 재생함
- 출처·라이선스: 사용자 제공, 세부 출처와 배포 이용 조건 미제공. 외부 공개·제출 전에 팀이 사용 권한을 확인해야 함

## Enemy Robot Hit Animation Images

- 종류: 일반·속도·탱크·보스 몬스터용 피격 이미지 4종
- 제공자: 프로젝트 사용자
- 제공일: 2026-08-07
- 저장 위치: `game/assets/enemy/hit animation/normal1_hit.png`, `game/assets/enemy/hit animation/spped1_hit.png`, `game/assets/enemy/hit animation/tank1_hit.png`, `game/assets/enemy/hit animation/boss1_hit.png`
- 사용 범위: 게임 런타임의 몬스터 직접 피해 피드백
- 출처·라이선스: 사용자 제공, 세부 출처와 배포 이용 조건 미제공. 외부 공개·제출 전에 팀이 사용 권한을 확인해야 함

## Current Tower Animation and UI Image Sets

- 종류: 타워 5종 Tier 1~4 본체·대기·공격 이미지와 현재 공통 UI PNG 세트
- 제공자: 프로젝트 사용자
- 제공일: 2026-08-07~2026-08-08
- 저장 위치: `game/assets/towers/charactor/`, `game/assets/ui/images/`
- 사용 범위: 설치 타워·상점 카드·공격 애니메이션과 타이틀·HUD·상점·옵션 UI
- 변경 사항: 런타임에서 프레임 분할, 종횡비 보존 배율과 9-패치 배치만 적용함
- 출처·라이선스: 사용자 제공, 세부 출처와 배포 이용 조건 미제공. 외부 공개·제출 전에 팀이 사용 권한을 확인해야 함

## 2026-08-07 런타임 에셋 정리

- 현재 게임에는 사용자 제공 `bg.png`·`bg_night.png`, 전투 VFX v2, UI의 최종 버전과 새 타워 캐릭터·공격 스프라이트를 사용한다.
- 아래 제작 기록 중 배경 v1~v7, 전투 VFX v1, 기존 타워 본체·분리 이펙트 v1, `gold_ore_drill_v1.png`, `game_clear_title_v1.png`, `speed_capsule_v1.png`, `pause_button_v1.png`의 저장 위치는 제작 당시 경로다. 해당 런타임 파일과 `.import`는 미참조 구버전 정리로 삭제했으며 Git 이력에서 복구할 수 있다.
- 제출용 원본 생성 파일과 제작·라이선스 기록은 재현성과 출처 증빙을 위해 유지한다.

## Jua

- 종류: 현재 게임 UI 글꼴
- 제작자: The Jua Project Authors
- 저작권 표기: Copyright 2018 The Jua Project Authors
- 공식 출처: https://github.com/google/fonts/tree/main/ofl/jua
- Google Fonts 소개: https://fonts.google.com/specimen/Jua
- 라이선스: SIL Open Font License 1.1
- 저장 위치: `game/assets/fonts/Jua-Regular.ttf`
- 사용 범위: 데스크톱 및 Web 빌드의 한국어·영문 UI 텍스트
- 변경 사항: 공식 TTF 바이너리를 수정하지 않고 그대로 사용함

라이선스 원문은 `game/assets/fonts/Jua-OFL.txt`에 함께 보관한다.

## Noto Sans KR

- 종류: 게임 UI 글꼴
- 제작자: The Noto Project Authors
- 출처: https://github.com/google/fonts/tree/main/ofl/notosanskr
- 라이선스: SIL Open Font License 1.1
- 저장 위치: `game/assets/fonts/NotoSansKR.ttf`
- 사용 범위: 이전 프로토타입 UI 및 폴백 검토용으로 저장소에 보존
- 변경 사항: 원본 가변 글꼴 바이너리는 수정하지 않았으며 Godot 리소스 경로를 안정적으로 유지하기 위해 파일명만 변경함

라이선스 원문과 원본 메타데이터는 `game/assets/fonts/OFL.txt`, `game/assets/fonts/METADATA.pb`에 함께 보관한다.

## Casual RPG Mine Background v1

- 종류: 게임 전장 및 상점 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_v1.png`
- 사용 범위: 지상 진입 구간, 지하 3개 전투층, 상점 뒤 광산 창고 배경
- 생성 방식: 사용자가 제공한 이미지 3장을 화풍·분위기·단면 구성 참고자료로만 사용해 새로운 16:9 캐주얼 판타지 광산 배경을 생성함
- 배포 포함 여부: 최종 생성 PNG만 게임과 함께 배포하며 참고 이미지는 저장소와 빌드에 포함하지 않음
- 참고 이미지 출처·라이선스: 사용자 제공, 출처 미제공. 결과물 제출 전에 팀이 원 출처와 참고 사용 가능 여부를 별도로 확인해야 함
- 제약: 생성 결과에 캐릭터, 몬스터, 터렛, UI, 문자, 로고와 워터마크를 포함하지 않도록 지시함

## Casual RPG Mine Night Background v1

- 종류: 낮 배경과 짝을 이루는 야간 게임 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_night_v1.png`
- 사용 범위: 밤 단계의 지상, 지하 3개 전투층과 상점 뒤 광산 창고 배경
- 생성 방식: `casual_rpg_mine_v1.png`를 편집 대상으로 사용하고 구도·지형·오브젝트 위치를 유지한 채 시간대와 조명만 야간으로 변경함
- 변경 범위: 코발트 밤하늘, 달빛, 별, 깊어진 동굴 그림자, 기존 횃불과 수정의 발광 강화
- 배포 포함 여부: 낮·밤 최종 PNG 두 장을 게임 빌드에 포함함
- 제약: 새로운 캐릭터·게임 오브젝트·UI·문자·로고·워터마크를 추가하지 않도록 지시함

## Casual RPG Mine Day/Night Background v2

- 종류: 세부 묘사와 명암 단계를 줄인 현재 사용 낮·밤 게임 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v2.png`, `game/assets/backgrounds/casual_rpg_mine_night_v2.png`
- 사용 범위: 현재 Web 빌드의 지상, 지하 3개 전투층과 상점 뒤 광산 창고 배경
- 생성 방식: v1 낮 배경을 편집 대상으로 사용해 기존 구도·발판·통로·광산 입구를 유지하면서 작은 돌 균열, 잎, 잔디, 수정 면과 회화적 노이즈를 큰 색면으로 통합함
- 단순화 기준: 세부 밀도를 약 35% 줄이고 재질별 명암을 약 5~7개의 읽기 쉬운 단계로 제한하도록 요청함
- 밤 버전 방식: 단순화된 낮 v2를 편집 대상으로 사용해 구조를 유지하고 시간대와 조명만 야간으로 변경함
- 배포 포함 여부: v2 낮·밤 PNG 두 장을 현재 게임과 함께 배포함
- 제약: 캐릭터·몬스터·터렛·UI·문자·로고·워터마크를 추가하지 않고 기존 게임 좌표에 맞는 열린 전투 공간을 유지하도록 지시함
- 참고 이미지 출처·라이선스: 최초 v1 생성에 사용한 레퍼런스는 사용자 제공, 출처 미제공. 제출 전에 팀이 원 출처와 참고 사용 가능 여부를 별도로 확인해야 함

## Casual RPG Mine Day/Night Background v3

- 종류: 레퍼런스 수준으로 대폭 단순화한 현재 사용 낮·밤 게임 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v3.png`, `game/assets/backgrounds/casual_rpg_mine_night_v3.png`
- 사용 범위: 현재 Web 빌드의 지상, 지하 3개 전투층과 상점 뒤 광산 창고 배경
- 생성 방식: 낮 v2를 편집 대상으로, 사용자가 제공한 모바일 게임 화면 2장을 스타일 참고로 사용해 층 구조와 게임 좌표는 유지하고 시각 정보량만 대폭 줄임
- 단순화 기준: 재질별 약 3~4개의 넓고 평평한 색면, 큰 실루엣과 최소한의 장식만 사용하고 작은 균열·자갈·잎·잔디·수정 면·나무결·회화적 노이즈를 70% 이상 줄이도록 요청함
- 밤 버전 방식: 단순화된 낮 v3를 편집 대상으로 사용해 모든 구조와 물체 위치를 유지하면서 하늘과 환경광만 야간으로 변경함
- 배포 포함 여부: v3 낮·밤 PNG 두 장을 현재 게임과 함께 배포함
- 제약: 스타일 참고 이미지의 UI·문자·캐릭터·아이콘·성 구조를 복제하지 않고, 배경에 캐릭터·몬스터·터렛·UI·문자·로고·워터마크를 추가하지 않도록 지시함
- 참고 이미지 출처·라이선스: 사용자 제공, 출처 미제공. 제출 전에 팀이 원 출처와 참고 사용 가능 여부를 별도로 확인해야 함

## Casual RPG Mine Day/Night Background v4

- 종류: 지상 진입·하강 동선을 명확히 하고 하늘 축척을 보정한 낮·밤 게임 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v4.png`, `game/assets/backgrounds/casual_rpg_mine_night_v4.png`
- 사용 범위: 현재 Web 빌드의 확장 하늘, 지상, 지하 3개 전투층과 상점 뒤 광산 창고 배경
- 생성 방식: v3 낮·밤 배경을 각각 정밀 편집 대상으로 사용해 지상 오른쪽 동굴 입구를 숲에서 이어지는 흙길로 바꾸고, 지상 왼쪽 끝에 B1로 내려가는 목재 지지대 통로를 추가함
- 야간 보정: 달 타원 역보정 시안은 실제 Web 축척에서 형태가 안정적이지 않아 사용하지 않고, 최종 밤 v4에는 원형 달을 다시 생성한 뒤 하늘 구간을 가로·세로 동일 배율로 렌더링하도록 구현함
- 후속 보정: 최초 밤 v4 시안에서 지하 전체로 연장된 사다리를 제거하고, v3 밤 배경을 참고해 B1 이하의 폭포·램프·발판·수정·창고 구도를 복원함. 확장 하늘의 남는 높이는 달·구름이 없는 단색 상단 영역으로 채움
- 배포 포함 여부: 최종 v4 낮·밤 PNG 두 장을 게임 빌드에 포함함
- 제약: 지하 3개 층과 창고의 게임 좌표를 유지하고 캐릭터·몬스터·터렛·UI·문자·로고·워터마크를 추가하지 않도록 지시함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 v3 배경을 편집 원본으로 사용함. 최초 v1 생성에 사용한 사용자 제공 레퍼런스의 원 출처와 참고 사용 가능 여부는 제출 전 팀 확인이 필요함

## Casual RPG Mine Day/Night Background v5

- 종류: 큰 색면과 단순한 실루엣 중심으로 다시 정리한 이전 낮·밤 게임 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v5.png`, `game/assets/backgrounds/casual_rpg_mine_night_v5.png`
- 사용 범위: 확장 하늘, 지상, 지하 3개 전투층과 상점 뒤 광산 창고 배경
- 생성 방식: 프로젝트 자체 생성 v4 배경과 사용자가 제공한 단순한 모바일 게임 배경 레퍼런스를 참고해 층·통로·입구 구도는 유지하고 암벽·수목·하늘·종유석의 세부 묘사와 명암 단계를 줄임
- 변경 범위: 지상 광산 입구 옆 큰 나무 제거, 지하 3개 가로등의 가로 위치 정렬, 지하 발판을 왼쪽 암벽까지 연결, 광산 내부를 따뜻한 갈색 계열로 변경, 종유석을 적은 수의 큰 각진 형태로 정리, 기존 파란 결정 장식을 황금색 결정으로 변경함
- 오브젝트 분리: 대형 채굴 광맥과 자동 드릴은 향후 기믹 적용을 위해 배경에 합성하지 않았으며 별도 승인 후 독립 오브젝트로 추가함
- 배포 포함 여부: 승인된 v5 낮·밤 PNG 두 장을 게임 빌드에 포함함
- 제약: 캐릭터·몬스터·터렛·UI·문자·로고·워터마크를 포함하지 않고, 왼쪽 암벽에는 대형 광맥을 그리지 않도록 지시함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 v4 배경과 사용자 제공 스타일 레퍼런스를 사용함. 사용자 제공 레퍼런스의 원 출처와 참고 사용 가능 여부는 제출 전 팀 확인이 필요함

## Casual RPG Mine Day/Night Background v6

- 종류: 균일 축척 수직 카메라용 세로형 낮·밤 게임 배경 일러스트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v6.png`, `game/assets/backgrounds/casual_rpg_mine_night_v6.png`
- 사용 범위: 현재 Web 빌드의 확장 하늘, 지상, 지하 3개 전투층과 하단 광산 창고 배경
- 생성 방식: 승인된 단순화 v5 배경을 구도·색상 참고로 사용해 하늘·지상·B1·B2·B3·창고를 세로로 충분히 벌린 1:2 비율의 새로운 스크롤용 배경으로 재구성함
- 변경 범위: 화면 폭 기준 균일 축척, 플랫폼 안전 영역 확보, 지상 흙길 2곳 제거, 광산 입구를 왼쪽 끝에서 안쪽으로 이동, B1~B3 조명을 단일 기둥형 매달림 랜턴으로 변경함
- 밤 버전 방식: 완성된 낮 v6를 구도 원본으로 사용해 지형과 오브젝트 위치를 유지하고 하늘·달·별·환경광만 야간으로 변경함
- 제약: 대형 황금 광물·드릴, 캐릭터·몬스터·터렛·UI·문자·로고·워터마크를 배경에 포함하지 않도록 지시함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 v5 및 v4 배경을 참고함

## Combined Gold Ore and Fixed Drill v1

- 종류: 바닥형 대형 황금 광물과 자동 고정식 드릴이 결합된 독립 환경 오브젝트
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/environment/gold_ore_drill_v1.png`
- 사용 범위: B1 발판 위의 자동 채굴 연출 및 향후 채굴 기믹 확장용 노드
- 생성 방식: 프로젝트 자체 생성 v5의 황금 결정 장식과 따뜻한 광산 팔레트를 참고해 황금 결정 군집 왼쪽과 고정식 드릴 오른쪽이 하나의 바닥 받침으로 이어지는 새 오브젝트를 생성함
- 후처리: 내장 이미지 생성의 단색 녹색 크로마키 배경을 로컬 `remove_chroma_key.py`로 제거하고 투명 여백을 잘라낸 PNG만 게임에 포함함
- 런타임 연출: GDScript에서 미세 진동, 호박색 상태등 점멸과 접촉부 먼지 점을 그리며 배경과 별도 노드로 유지함
- 제약: 캐릭터·조작자·배경·플랫폼·UI·문자·로고·워터마크 없이 생성함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 v5 배경과 이번 작업에서 생성한 미적용 광물·드릴 후보를 참고함
- 현재 사용 상태: 향후 기믹 후보 에셋으로 파일만 보관하며, 2026-08-04 사용자 지시에 따라 현재 전장에서는 인스턴스화하지 않음

## Generated Day/Night HUD v2

- 종류: 좌측 상단 낮·밤 단계 및 웨이브 표시용 HUD 프레임과 회전 아이콘
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-04
- 저장 위치: `game/assets/ui/day_night_hud_day_frame_v2.png`, `game/assets/ui/day_night_hud_night_frame_v2.png`, `game/assets/ui/day_night_sun_icon_v1.png`, `game/assets/ui/day_night_moon_icon_v1.png`
- 사용 범위: 현재 Web 빌드의 좌측 상단 낮·밤 및 웨이브 HUD
- 생성 방식: 현재 사용 중인 낮·밤 광산 배경 v3를 스타일 참고로 사용해 굵은 남색 외곽선, 둥근 캐주얼 RPG 형태, 3~4단계 색면을 가진 새로운 반원형 HUD를 생성함
- 후속 편집: 최초 낮 HUD에서 고정 해 장식과 돌출부를 제거해 아이콘 없는 낮 프레임을 만들고, 동일 구도를 야간 팔레트로 바꾼 밤 프레임을 생성함
- 아이콘 제작: 같은 스타일의 해와 초승달·별 아이콘을 별도 생성해 GDScript에서 반원 내부 궤도 이동·회전 및 교차 페이드에 사용함
- 투명 처리: 내장 이미지 생성의 단색 크로마키 배경을 로컬 `remove_chroma_key.py` 도구로 제거한 뒤 투명 PNG만 배포함
- 배포 포함 여부: 최종 투명 PNG 4개만 게임 빌드에 포함하며 크로마키 중간 파일은 포함하지 않음
- 참고 이미지: 사용자가 제공한 러프 HUD 이미지는 기능 개념만 참고하고 구체적인 형태를 복제하지 않았으며, 스타일은 프로젝트 자체 생성 배경 v3에 맞춤
- 제약: 텍스트·숫자·버튼·배경 장면·캐릭터·몬스터·로고·워터마크 없이 생성하도록 지시함

## Five Tower Tier Sprite Sets and Separated Effects v1

- 종류: 근접·원거리·지속·둔화·기절 타워의 Tier 1~4 본체 스프라이트와 분리 이펙트
- 제작 도구: OpenAI 내장 이미지 생성 도구 및 로컬 투명화·분리 후처리 스크립트
- 제작일: 2026-08-04
- 본체 저장 위치: `game/assets/towers/bodies/`의 `melee_t1..t4.png`, `ranged_t1..t4.png`, `dot_t1..t4.png`, `slow_t1..t4.png`, `stun_t1..t4.png`
- 이펙트 저장 위치: `game/assets/towers/effects/dot_flame_t1..t4.png`, `game/assets/towers/effects/stun_lightning_t4.png`
- 생성 방식: 사용자가 제공한 5종×4단계 콘셉트 시트를 타입별로 분리해, 프로젝트 광산 배경과 어울리는 캐주얼 판타지·굵은 외곽선·단순한 명암의 정면 idle 스프라이트로 다시 생성함
- 후속 요청 반영: 지속 타워 Tier 4 본체 묘사를 강화하되 브레스는 제거했고, 지속 타워의 모든 불꽃과 기절 타워 Tier 4 번개는 본체에서 완전히 제거해 별도 투명 이펙트 시트로 생성함
- 후처리: 생성 결과의 마젠타 크로마키를 `remove_chroma_key.py`로 제거하고 `tools/process_tower_sprites.py`에서 불투명 연결 성분을 기준으로 각 Tier를 256×256 투명 PNG로 분리·바닥 정렬함
- 런타임 사용: 본체와 이펙트를 서로 다른 `Sprite2D` 노드로 구성하고, Tier별로 본체 크기를 조금씩 키우며 불꽃·번개에는 미세한 idle 펄스를 적용함
- 상점 사용: 유색 이미지 배경 판넬 없이 Tier 1 본체 스프라이트를 투명 배경 그대로 표시함
- 원본 생성 파일 보관: `submission/ai-usage/generated-assets/towers/`
- 참고 이미지 출처·라이선스: 사용자가 제공한 AI 생성 콘셉트 이미지이며 원 생성 도구·세부 이용 조건은 제출 전 팀 확인이 필요함. 최종 사용 PNG는 OpenAI 내장 이미지 생성 도구로 새로 생성한 결과물임
- 제약: 스프라이트 시트 자체를 게임에 표시하지 않고 각 타입·Tier를 개별 파일로 사용하며, 배경·UI·문자·로고·워터마크를 포함하지 않도록 지시함

## Casual RPG Mine Day/Night Background v7

- 종류: 캐주얼 판타지 광산 세로형 낮·밤 배경
- 제작 도구: OpenAI 내장 이미지 생성 도구 및 로컬 픽셀 정렬 후처리
- 제작일: 2026-08-05
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v7.png`, `game/assets/backgrounds/casual_rpg_mine_night_v7.png`
- 생성 방식: 프로젝트 자체 생성 v6 배경을 편집 원본으로 사용해 작은 황금 광석 군집과 종유석의 수·크기·간격을 불규칙하게 변경함
- 낮·밤 동기화: 최종 낮 후보를 밤 변환 원본으로 사용하고, B1~B3 플랫폼 상단이 두 이미지에서 같은 픽셀 행에 놓이도록 밤 결과를 1px 정렬함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 v6 배경만 직접 편집 원본으로 사용함
- 제약: 플랫폼·입구·가로등·지지대 등 게임 좌표에 영향을 주는 구조는 이동하지 않고 캐릭터·UI·문자·워터마크를 포함하지 않도록 지시함

## Combat Projectile and Hitscan VFX v1

- 종류: 원거리 콩알, 화염, 눈덩이 투사체와 할퀴기, 전기 충전, 낙뢰, 기절 별 이펙트
- 제작 도구: OpenAI 내장 이미지 생성 도구 및 로컬 크로마키 제거·개별 PNG 분리 후처리
- 제작일: 2026-08-05
- 저장 위치: `game/assets/combat_vfx/`
- 생성 방식: 프로젝트 자체 생성 타워 스프라이트와 v7 광산 배경을 스타일 참고로 사용해 단순한 캐주얼 RPG형 전투 이펙트 원본 아틀라스를 생성함
- 후처리: 마젠타 크로마키 배경을 제거하고 7개 효과를 각각 투명 PNG로 잘라 게임에는 개별 파일만 포함함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 타워 및 배경 에셋만 스타일 참고로 사용함
- 제약: 캐릭터·배경·문자·로고·워터마크를 포함하지 않고 작은 전투 크기에서도 실루엣이 구분되도록 지시함

## Casual RPG Mine Day/Night Background v8

- 종류: 지상 카메라 천체 가시성을 보정한 캐주얼 판타지 광산 세로형 낮·밤 배경
- 제작 도구: OpenAI 내장 이미지 생성 도구
- 제작일: 2026-08-05
- 저장 위치: `game/assets/backgrounds/casual_rpg_mine_day_v8.png`, `game/assets/backgrounds/casual_rpg_mine_night_v8.png`
- 생성 방식: 프로젝트 자체 생성 v7 낮·밤 배경을 각각 직접 편집 원본으로 사용해 낮에는 산 능선 부근에 원형 해를 추가하고, 밤에는 기존 달을 같은 산 능선 높이로 이동함
- 구도 보존: 원본과 같은 `887×1774` 크기를 유지하고 지상·B1·B2·B3·창고의 플랫폼 및 오브젝트 구도를 변경하지 않도록 지시함. 런타임에서도 낮·밤에 동일 좌표와 동일 배율을 적용함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 v7 낮·밤 배경만 직접 편집 원본으로 사용함
- 제약: 해·달 이외의 지형·플랫폼·입구·가로등·광석·종유석·소품을 변경하지 않고 캐릭터·UI·문자·워터마크를 포함하지 않도록 지시함

## Current Day/Night Forest Mine Background

- 종류: 지상 숲과 지하 3개 전투층을 포함한 현재 낮·밤 세로형 배경 2종
- 제공자: 프로젝트 사용자
- 제공일: 2026-08-07
- 저장 위치: `game/assets/backgrounds/bg.png`, `game/assets/backgrounds/bg_night.png`
- 사용 범위: 현재 게임 런타임의 낮·밤 전장 배경
- 변경 사항: 원본 픽셀은 수정하지 않고 두 `887×1774` 이미지를 같은 좌표와 가로·세로 균일 배율로 렌더링함
- 출처·라이선스: 사용자 제공, 세부 출처와 배포 이용 조건 미제공. 외부 공개·제출 전에 팀이 사용 권한을 확인해야 함

## Combat Projectile, Flamethrower and Stun VFX v2

- 종류: 원거리 콩알, 둔화 눈덩이, 지속 화염방사, 근접 할퀴기, 은은한 기절 충전 고리, 먹구름 낙뢰, 기절 별 헤일로
- 제작 도구: OpenAI 내장 이미지 생성 도구 및 로컬 크로마키 제거·개별 PNG 분리 후처리
- 제작일: 2026-08-05
- 저장 위치: `game/assets/combat_vfx/`의 파일명 접미사 `_v2.png` 7종
- 원본 생성 파일 보관: `submission/ai-usage/generated-assets/combat-vfx/combat_vfx_v2_atlas.png`
- 생성 방식: 프로젝트 자체 생성 타워 스프라이트와 광산 배경의 굵은 외곽선·단순한 명암·따뜻한 캐주얼 판타지 팔레트를 참고해 투명화 가능한 단색 크로마키 아틀라스로 새로 생성함
- 후처리: `remove_chroma_key.py`로 크로마키 배경을 제거하고 각 효과를 불투명 영역 기준으로 분리·여백 정리함
- 런타임 사용: 콩알과 눈덩이의 트레일은 이미지에 고정하지 않고 실제 이동 좌표를 따라 GDScript로 생성함. 화염방사는 포구와 대상 사이에서 길이가 변하는 전용 노드로 사용함
- 기절 연출: 작은 무표정 먹구름부터 지면 섬광까지 이어지는 낙뢰를 타격 순간에 표시하고, 별 헤일로는 몬스터의 실제 기절 지속시간과 동기화함
- 참고 이미지 출처·라이선스: 프로젝트 자체 생성 타워 및 배경 에셋만 스타일 참고로 사용함
- 제약: 캐릭터·배경·문자·로고·워터마크를 포함하지 않고 작은 전투 크기에서도 실루엣이 구분되도록 지시함

## SLOW Tier Explosion, Ice and Blizzard VFX

- 종류: 감속 터렛 Tier 2·3 눈덩이 폭발, Tier 3 횡스크롤 빙판, Tier 4 재사용 눈보라 파티클
- 제작 도구: OpenAI 내장 이미지 생성 도구 및 로컬 크로마키 제거 후처리
- 제작일: 2026-08-09
- 저장 위치: `game/assets/combat_vfx/slow_snowball_explosion_v1.png`, `game/assets/combat_vfx/slow_ice_patch_v1.png`, `game/assets/combat_vfx/slow_blizzard_particle_v1.png`
- 생성 방식: 기존 감속 눈덩이의 각진 셀 셰이딩과 얼음색·짙은 남색 외곽선을 기준으로 세 독립 이미지를 단색 초록 크로마키 배경에 생성함
- 후처리: `remove_chroma_key.py`로 배경을 제거하고 알파 채널과 가시 영역을 검증해 투명 PNG로 변환함
- 런타임 사용: 폭발은 명중 지점에 한 번 표시하고, 빙판은 횡스크롤 발판 접지선에 맞춰 배치하며, 눈보라 파티클 하나는 위치·크기·속도·투명도를 달리한 여러 `Sprite2D` 인스턴스로 반복 사용함
- 참고 이미지 출처·라이선스: 프로젝트의 OpenAI 생성 전투 VFX v2만 스타일 기준으로 사용했으며 외부 이미지 에셋을 직접 포함하지 않음
- 제약: 캐릭터·배경·플랫폼·문자·로고·워터마크를 포함하지 않도록 지시함
