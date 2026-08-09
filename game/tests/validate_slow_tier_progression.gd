extends SceneTree

# 감속 포탑 Tier 1~4의 단일 눈덩이, 범위 폭발, 접촉 빙판과 라인 전체 눈보라를 검증한다.
const TowerScript := preload("res://scripts/tower.gd")
const MONSTER_SCENE := preload("res://scenes/entities/monster.tscn")


func _init() -> void:
	call_deferred("_run_validation")


func _run_validation() -> void:
	if not _validate_tier_one_existing_projectile():
		return
	if not _validate_tier_two_area_slow_explosion():
		return
	if not _validate_tier_three_contact_ice():
		return
	if not _validate_tier_four_lane_blizzard():
		return
	print("SLOW tier progression validation passed.")
	quit(0)


func _validate_tier_one_existing_projectile() -> bool:
	var arena := _create_arena()
	var tower := _create_tower(arena, 1)
	var target := _create_monster(arena, 180.0, 0)
	tower._process(tower.attack_interval_sec)
	var projectile := _latest_projectile()
	var waited_for_impact := projectile != null and is_equal_approx(target.hp, 100.0)
	if projectile != null:
		projectile._process(1.0)
	var passed := waited_for_impact and is_equal_approx(target.hp, 90.0) \
		and target.slow_multiplier < 1.0 \
		and get_nodes_in_group("slow_snowball_explosions").is_empty() \
		and get_nodes_in_group("slow_ice_patches").is_empty()
	arena.free()
	if not passed:
		_fail("SLOW Tier 1 must keep the existing single-target snowball")
	return passed


func _validate_tier_two_area_slow_explosion() -> bool:
	var arena := _create_arena()
	var tower := _create_tower(arena, 2)
	var primary := _create_monster(arena, 180.0, 0)
	var adjacent := _create_monster(arena, 320.0, 0)
	var distant := _create_monster(arena, 520.0, 0)
	tower._process(tower.attack_interval_sec)
	var projectile := _latest_projectile()
	if projectile != null:
		projectile._process(1.0)
	var effects := get_nodes_in_group("slow_snowball_explosions")
	var effect = effects[0] if not effects.is_empty() else null
	var passed := projectile != null and effect != null \
		and is_equal_approx(primary.hp, 90.0) and is_equal_approx(adjacent.hp, 100.0) \
		and primary.slow_multiplier < 1.0 and adjacent.slow_multiplier < 1.0 \
		and is_equal_approx(distant.slow_multiplier, 1.0) \
		and get_nodes_in_group("slow_ice_patches").is_empty()
	arena.free()
	if not passed:
		_fail("SLOW Tier 2 explosion must slow every nearby same-floor enemy and damage only its target")
	return passed


func _validate_tier_three_contact_ice() -> bool:
	var arena := _create_arena()
	var tower := _create_tower(arena, 3)
	var target := _create_monster(arena, 180.0, 0)
	tower._process(tower.attack_interval_sec)
	var projectile := _latest_projectile()
	if projectile != null:
		projectile._process(1.0)
	var patches := get_nodes_in_group("slow_ice_patches")
	var patch = patches[0] if not patches.is_empty() else null
	# 폭발의 시간제 둔화를 먼저 만료시켜 빙판 접촉 효과만 독립적으로 확인한다.
	target._process_status_effects(4.1)
	if patch != null:
		patch._process(0.01)
	var slowed_on_contact := target.slow_multiplier < 1.0 \
		and target.persistent_slow_multipliers.has(patch.slow_source_id)
	target.position.x += 500.0
	if patch != null:
		patch._process(0.01)
	var passed := patch != null and patch.ice_sprite.texture != null and slowed_on_contact \
		and is_equal_approx(target.slow_multiplier, 1.0) \
		and not target.persistent_slow_multipliers.has(patch.slow_source_id)
	arena.free()
	if not passed:
		_fail("SLOW Tier 3 ice must slow only while a same-floor enemy touches it")
	return passed


func _validate_tier_four_lane_blizzard() -> bool:
	var arena := _create_arena()
	var tower := _create_tower(arena, 4)
	var near_target := _create_monster(arena, 180.0, 0)
	var far_target := _create_monster(arena, 700.0, 0)
	var other_floor := _create_monster(arena, 180.0, 1)
	tower._process(tower.attack_interval_sec)
	var effects := get_nodes_in_group("slow_blizzard_effects")
	var effect = effects[0] if not effects.is_empty() else null
	var passed: bool = is_equal_approx(near_target.hp, 90.0) and is_equal_approx(far_target.hp, 90.0) \
		and near_target.slow_multiplier < 1.0 and far_target.slow_multiplier < 1.0 \
		and is_equal_approx(other_floor.hp, 100.0) and is_equal_approx(other_floor.slow_multiplier, 1.0) \
		and get_nodes_in_group("tower_projectiles").is_empty() \
		and effect != null and effect.particle_sprites.size() == effect.PARTICLE_COUNT
	arena.free()
	if not passed:
		_fail("SLOW Tier 4 must hitscan the full same-floor lane and repeat one snow-gust texture")
	return passed


func _create_arena() -> Node2D:
	var arena := Node2D.new()
	root.add_child(arena)
	return arena


func _create_tower(arena: Node2D, tower_tier: int) -> PrototypeTower:
	var tower := TowerScript.new() as PrototypeTower
	arena.add_child(tower)
	tower.position = Vector2(100.0, -100.0)
	tower.setup({
		"id": "turretSlow%d" % tower_tier,
		"display_name": "둔화 포탑",
		"type": "SLOW",
		"next_turret_id": "-1",
		"tier": tower_tier,
		"damage": 10.0,
		"attack_interval_sec": 0.5,
		"range_px": 300.0,
		"cc_duration": 4.0,
		"cc_value": 0.5,
		"color_hex": "72e0d1",
	}, 0, false)
	return tower


func _create_monster(arena: Node2D, x_position: float, combat_floor: int) -> PrototypeMonster:
	var monster := MONSTER_SCENE.instantiate() as PrototypeMonster
	arena.add_child(monster)
	var path := PackedVector2Array([
		Vector2(900.0, -500.0), Vector2(850.0, -500.0), Vector2(800.0, -500.0),
		Vector2(760.0, 0.0), Vector2(-300.0, 0.0),
		Vector2(760.0, 500.0), Vector2(-300.0, 500.0),
	])
	monster.setup({
		"id": "normal1", "display_name": "일반 몬스터", "type": "NORMAL",
		"max_hp": 100.0, "move_speed_px_sec": 100.0, "reward_gold": 1,
	}, path)
	monster.path_index = 3 if combat_floor == 0 else 5
	monster.move_state = PrototypeMonster.MoveState.WALKING
	monster.scale = Vector2.ONE * PrototypeMonster.MONSTER_VISUAL_SCALE
	monster.position = Vector2(x_position, monster.path_points[monster.path_index].y)
	return monster


func _latest_projectile() -> PrototypeTowerProjectile:
	var projectiles := get_nodes_in_group("tower_projectiles")
	return projectiles[-1] as PrototypeTowerProjectile if not projectiles.is_empty() else null


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
