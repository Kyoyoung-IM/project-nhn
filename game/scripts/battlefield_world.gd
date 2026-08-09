class_name PrototypeBattlefieldWorld
extends Node2D

# 고정 HUD와 상점 아래에서 전체 층을 함께 보여주는 배경 전용 그리기 노드다.
# 전투 오브젝트와 분리되어 상점 카드 사이에서도 배경만 끊김 없이 이어진다.

const DAY_ENVIRONMENT_BACKGROUND := preload("res://assets/backgrounds/bg.png")
const NIGHT_ENVIRONMENT_BACKGROUND := preload("res://assets/backgrounds/bg_night.png")

# 새 낮·밤 원본은 사실상 16:9이므로 1920×1080 화면에 직접 균일 확대한다.
# 원본의 0.02% 미만 비율 차이는 세로 중앙 크롭으로 흡수해 배경을 찌그러뜨리지 않는다.
const REFERENCE_VIEWPORT_SIZE := Vector2(1920.0, 1080.0)
const BACKGROUND_SOURCE_SIZE := Vector2(1774.0, 998.0)
const BACKGROUND_UNIFORM_SCALE := maxf(
	REFERENCE_VIEWPORT_SIZE.x / BACKGROUND_SOURCE_SIZE.x,
	REFERENCE_VIEWPORT_SIZE.y / BACKGROUND_SOURCE_SIZE.y
)
const BACKGROUND_DRAW_SIZE := BACKGROUND_SOURCE_SIZE * BACKGROUND_UNIFORM_SCALE
const BACKGROUND_DRAW_OFFSET := (REFERENCE_VIEWPORT_SIZE - BACKGROUND_DRAW_SIZE) * 0.5

# 낮/밤 원본에서 실제로 캐릭터 발이 닿는 지상·B1·B2·B3 발판 상단 행이다.
const PLATFORM_SOURCE_ROWS := [213.0, 383.0, 556.0, 725.0]

# 낮 0.0과 밤 1.0 사이의 배경 교차 페이드 값이다.
var night_visual_amount: float = 0.0:
	set(value):
		night_visual_amount = clampf(value, 0.0, 1.0)
		queue_redraw()

# 같은 구도의 낮·밤 배경을 교차시켜 그린다.
func _draw() -> void:
	_draw_environment_background(DAY_ENVIRONMENT_BACKGROUND, Color.WHITE)
	if night_visual_amount > 0.001:
		_draw_aligned_night_background(Color(1.0, 1.0, 1.0, night_visual_amount))


# 16:9 원본 전체를 기준 화면에 균일 확대하고 중앙 정렬한다.
func _draw_environment_background(texture: Texture2D, modulation: Color) -> void:
	draw_texture_rect(
		texture,
		Rect2(BACKGROUND_DRAW_OFFSET, BACKGROUND_DRAW_SIZE),
		false,
		modulation
	)


# 밤 배경은 낮과 동일 좌표계로 그려 교차 페이드 중에도 플랫폼이 움직이지 않게 한다.
func _draw_aligned_night_background(modulation: Color) -> void:
	draw_texture_rect(
		NIGHT_ENVIRONMENT_BACKGROUND,
		Rect2(BACKGROUND_DRAW_OFFSET, BACKGROUND_DRAW_SIZE),
		false,
		modulation
	)
