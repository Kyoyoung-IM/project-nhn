class_name PrototypeSlowBlizzardEffect
extends Node2D

# Tier 4 히트스캔 순간 단일 눈보라 PNG를 여러 번 배치해 라인 위에 내리는 눈을 만든다.
const PARTICLE_TEXTURE := preload("res://assets/combat_vfx/slow_blizzard_particle_v1.png")
const DURATION_SEC := 0.72
const PARTICLE_COUNT := 18
const LANE_LEFT_X := -1797.0
const LANE_RIGHT_X := 3717.0
const BASE_DRAW_SIZE := Vector2(760.0, 380.0)

var remaining_sec: float = 0.0
var particle_sprites: Array[Sprite2D] = []
var particle_velocities: Array[Vector2] = []


func setup(lane_floor_y: float) -> void:
	remaining_sec = DURATION_SEC
	z_index = 47
	for particle_index in PARTICLE_COUNT:
		var particle := Sprite2D.new()
		particle.name = "SnowGust%02d" % (particle_index + 1)
		particle.texture = PARTICLE_TEXTURE
		particle.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		var phase := float(particle_index)
		var lane_progress := (phase + 0.35 * sin(phase * 2.17)) / float(PARTICLE_COUNT - 1)
		particle.position = Vector2(
			lerpf(LANE_LEFT_X, LANE_RIGHT_X, lane_progress),
			lane_floor_y - lerpf(90.0, 430.0, fmod(phase * 0.618, 1.0))
		)
		var size_factor := 0.72 + fmod(phase * 0.371, 1.0) * 0.58
		particle.scale = BASE_DRAW_SIZE / particle.texture.get_size() * size_factor
		particle.modulate.a = 0.54 + fmod(phase * 0.257, 1.0) * 0.38
		add_child(particle)
		particle_sprites.append(particle)
		particle_velocities.append(Vector2(250.0 + fmod(phase * 71.0, 190.0), 300.0 + fmod(phase * 43.0, 170.0)))
	add_to_group("slow_blizzard_effects")


func _process(delta: float) -> void:
	remaining_sec = maxf(0.0, remaining_sec - delta)
	var progress := 1.0 - remaining_sec / DURATION_SEC
	var alpha := 1.0 - clampf((progress - 0.56) / 0.44, 0.0, 1.0)
	for particle_index in particle_sprites.size():
		var particle := particle_sprites[particle_index]
		particle.position += particle_velocities[particle_index] * delta
		particle.modulate.a = minf(particle.modulate.a, alpha)
	if remaining_sec <= 0.0:
		queue_free()
