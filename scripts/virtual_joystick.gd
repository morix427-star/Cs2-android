extends Control

@export var max_radius := 120.0
@export var deadzone := 0.15

var base_pos := Vector2.ZERO
var knob_pos := Vector2.ZERO
var output := Vector2.ZERO
var active := false
var touch_index := -1

@onready var bg: TextureRect = $Background
@onready var knob: TextureRect = $Knob

func _ready():
	base_pos = size / 2.0
	knob_pos = base_pos
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _input(event):
	if event is InputEventScreenTouch:
		var local = get_global_transform_with_canvas().affine_inverse() * event.position
		if event.pressed and not active and Rect2(Vector2.ZERO, size).has_point(local):
			active = true
			touch_index = event.index
			base_pos = local
			_update_knob(local)
		elif not event.pressed and event.index == touch_index:
			active = false
			touch_index = -1
			output = Vector2.ZERO
			_reset()

	elif event is InputEventScreenDrag and event.index == touch_index:
		var local = get_global_transform_with_canvas().affine_inverse() * event.position
		_update_knob(local)

	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var local = get_global_transform_with_canvas().affine_inverse() * event.position
		if event.pressed and not active and Rect2(Vector2.ZERO, size).has_point(local):
			active = true
			base_pos = local
			_update_knob(local)
		elif not event.pressed and active:
			active = false
			output = Vector2.ZERO
			_reset()

	elif event is InputEventMouseMotion and active:
		var local = get_global_transform_with_canvas().affine_inverse() * event.position
		_update_knob(local)

func _update_knob(point: Vector2):
	var delta = point - base_pos
	if delta.length() > max_radius:
		delta = delta.normalized() * max_radius
	knob_pos = base_pos + delta
	output = delta / max_radius
	if output.length() < deadzone:
		output = Vector2.ZERO
	queue_redraw()

func _reset():
	base_pos = size / 2.0
	knob_pos = base_pos
	queue_redraw()

func get_axis() -> Vector2:
	return output
