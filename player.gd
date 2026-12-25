extends CharacterBody3D

@export var speed := 5.0
@export var max_health := 100.0
var health := max_health

@onready var cam := $Camera3D
@onready var vm := $WeaponViewmodel
@onready var shot_timer := $ShootTimer
@onready var controls := get_node("../MobileControls")

func _ready():
	add_to_group("player")
	shot_timer.wait_time = 0.1

func _physics_process(delta):
	var joy = controls.get_movement() if controls else Vector2.ZERO
	var kb = Vector3(Input.get_axis("move_left", "move_right"), 0, Input.get_axis("move_forward", "move_back"))
	var input = Vector2(kb.x + joy.x, kb.z - joy.y)
	if input.length() > 1.0:
		input = input.normalized()
	var dir = (transform.basis * Vector3(input.x, 0, input.y))
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	move_and_slide()

	if Input.is_action_just_pressed("shoot"):
		vm.fire()
		var q = PhysicsRayQueryParameters3D.create(cam.global_position, cam.global_position - cam.global_transform.basis.z * 100)
		var hit = get_world_3d().direct_space_state.intersect_ray(q)
		if hit and hit.collider.has_method("take_damage"):
			hit.collider.take_damage(25)

func take_damage(a):
	health -= a
