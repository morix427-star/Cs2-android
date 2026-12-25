extends Node3D
@export var sway := 0.002
var base_pos := Vector3.ZERO
@onready var model: Node3D = $Model

func _ready():
	base_pos = position

func _process(delta):
	var m = get_viewport().get_mouse_position() - get_viewport().size / 2.0
	position = position.lerp(base_pos + Vector3(-m.x * sway, m.y * sway, 0), delta * 8.0)

func fire():
	position.z += 0.05
	rotation.x += 0.05
