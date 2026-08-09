class_name PrototypeSlowSnowballExplosion
extends Node2D

# Tier 2·3 감속 눈덩이의 명중 지점에 표시하고 같은 층 인접 적에게 둔화를 전파한다.
const EXPLOSION_TEXTURE := preload("res://assets/combat_vfx/slow_snowball_explosion_v1.png")
const SlowIcePatchScript := preload("res://scripts/slow_ice_patch.gd")
const DURATION_SEC := 0.42
const DRAW_SIZE := Vector2.ONE * 230.0
# 별도 기획 수치 확정 전 DOT 인접 범위와 같은 한 슬롯 PLACEHOLDER를 사용한다.
const SLOW_RADIUS_PX := 180.0

var remaining_sec: float = 0.0
var explosion_sprite: Sprite2D


func setup(floor_index: int, slow_duration: float, slow_value: float, tier: int, floor_y: float) -> void:
	remaining_sec = DURATION_SEC
	z_index = 48
	explosion_sprite = Sprite2D.new()
	explosion_sprite.name = "ExplosionSprite"
	explosion_sprite.texture = EXPLOSION_TEXTURE
	explosion_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	explosion_sprite.scale = DRAW_SIZE / explosion_sprite.texture.get_size() * 0.58
	add_child(explosion_sprite)
	_apply_area_slow(floor_index, slow_duration, slow_value)
	if tier >= 3:
		var ice_patch := SlowIcePatchScript.new()
		get_parent().add_child(ice_patch)
		ice_patch.position = Vector2(position.x, floor_y)
		ice_patch.setup(floor_index, slow_duration, slow_value)
	add_to_group("slow_snowball_explosions")


func _process(delta: float) -> void:
	remaining_sec = maxf(0.0, remaining_sec - delta)
	var progress := 1.0 - remaining_sec / DURATION_SEC
	var size_factor := lerpf(0.58, 1.16, minf(1.0, progress * 1.8))
	explosion_sprite.scale = DRAW_SIZE / explosion_sprite.texture.get_size() * size_factor
	explosion_sprite.modulate.a = 1.0 - clampf((progress - 0.56) / 0.44, 0.0, 1.0)
	if remaining_sec <= 0.0:
		queue_free()


func _apply_area_slow(floor_index: int, slow_duration: float, slow_value: float) -> void:
	for node in get_tree().get_nodes_in_group("prototype_monsters"):
		var monster := node as PrototypeMonster
		if monster == null or not monster.is_in_combat_floor():
			continue
		if monster.current_combat_floor() != floor_index:
			continue
		if absf(monster.position.x - position.x) > SLOW_RADIUS_PX:
			continue
		monster.apply_timed_slow(slow_duration, slow_value)
