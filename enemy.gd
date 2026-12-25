extends CharacterBody3D
var hp := 100.0
var player: Node3D
func _ready():
	player = get_tree().get_first_node_in_group("player")
	add_to_group("enemy")
func _physics_process(delta):
	if player:
		var d = (player.global_position - global_position); d.y = 0
		if d.length() > 2:
			d = d.normalized(); velocity = d * 3.0; move_and_slide()
func take_damage(a): hp -= a; if hp <= 0: queue_free()
