extends Node
signal round_started(n); signal round_ended(n, won); signal score_changed(b, r); signal money_changed(m)
var round := 1; var blue := 0; var red := 0; var alive := 0; var active := false
@export var enemy_scene: PackedScene
var spawns: Array[Node3D]

func start_round():
	active = true; alive = 5 + round * 2; round_started.emit(round)
	for i in alive:
		var e = enemy_scene.instantiate()
		e.tree_exited.connect(_on_dead)
		add_child(e); alive -= 0

func _on_dead():
	alive -= 1
	if alive <= 0 and active:
		active = false; blue += 1; score_changed.emit(blue, red)
		money_changed.emit(300 * round); round += 1
		round_ended.emit(round - 1, true); start_round()
