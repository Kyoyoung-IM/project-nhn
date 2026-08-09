class_name PrototypeSlowIcePatch
extends Node2D

# Tier 3 폭발 지점의 접지선에 잠시 남아 접촉 중인 같은 층 적만 둔화한다.
const ICE_TEXTURE := preload("res://assets/combat_vfx/slow_ice_patch_v1.png")
const VISIBLE_WIDTH_PX := 480.0
# 원본 1672×941 캔버스 안 실제 얼음 픽셀 경계를 정규화해 투명 여백과 무관하게 접지한다.
const VISIBLE_BOUNDS_NORMALIZED := Rect2(54.0 / 1672.0, 451.0 / 941.0, 1565.0 / 1672.0, 105.0 / 941.0)
# 별도 기획 수치 확정 전 한 슬롯보다 조금 넓게 쓰는 PLACEHOLDER 반폭이다.
const HALF_WIDTH_PX := 240.0

var floor_index: int = -1
var remaining_sec: float = 0.0
var slow_value: float = 0.0
var slow_source_id: int = 0
var touching_monsters: Dictionary = {}
var ice_sprite: Sprite2D


func setup(assigned_floor_index: int, duration: float, value: float) -> void:
	floor_index = assigned_floor_index
	remaining_sec = maxf(0.01, duration)
	slow_value = value
	slow_source_id = get_instance_id()
	z_index = 18
	ice_sprite = Sprite2D.new()
	ice_sprite.name = "IceSprite"
	ice_sprite.texture = ICE_TEXTURE
	ice_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	var texture_size := ice_sprite.texture.get_size()
	var visible_bounds := Rect2(texture_size * VISIBLE_BOUNDS_NORMALIZED.position, texture_size * VISIBLE_BOUNDS_NORMALIZED.size)
	var uniform_scale := VISIBLE_WIDTH_PX / visible_bounds.size.x
	var visible_bottom_center := Vector2(visible_bounds.get_center().x, visible_bounds.end.y)
	ice_sprite.position = -(visible_bottom_center - texture_size * 0.5) * uniform_scale
	ice_sprite.scale = Vector2.ONE * uniform_scale
	add_child(ice_sprite)
	add_to_group("slow_ice_patches")


func _process(delta: float) -> void:
	remaining_sec = maxf(0.0, remaining_sec - delta)
	_update_contacts()
	var lifetime := maxf(0.001, remaining_sec)
	ice_sprite.modulate.a = clampf(lifetime / 0.35, 0.0, 0.88)
	if remaining_sec <= 0.0:
		_clear_contacts()
		queue_free()


func _exit_tree() -> void:
	_clear_contacts()


func _update_contacts() -> void:
	var current_contacts: Dictionary = {}
	for node in get_tree().get_nodes_in_group("prototype_monsters"):
		var monster := node as PrototypeMonster
		if monster == null or not monster.is_in_combat_floor():
			continue
		if monster.current_combat_floor() != floor_index:
			continue
		if absf(monster.position.x - position.x) > HALF_WIDTH_PX:
			continue
		current_contacts[monster.get_instance_id()] = monster
		monster.apply_persistent_slow(slow_source_id, slow_value)
	for monster_id in touching_monsters:
		if current_contacts.has(monster_id):
			continue
		var previous = touching_monsters[monster_id]
		if is_instance_valid(previous):
			previous.remove_persistent_slow(slow_source_id)
	touching_monsters = current_contacts


func _clear_contacts() -> void:
	for monster in touching_monsters.values():
		if is_instance_valid(monster):
			monster.remove_persistent_slow(slow_source_id)
	touching_monsters.clear()
