extends CanvasLayer

@onready var stick := $VirtualJoystick
@onready var fire_btn := $FireButton
@onready var reload_btn := $ReloadButton
@onready var buy_btn := $BuyButton

func _ready():
	fire_btn.button_down.connect(func(): Input.action_press("shoot"))
	fire_btn.button_up.connect(func(): Input.action_release("shoot"))
	reload_btn.pressed.connect(func(): get_tree().call_group("player", "reload"))
	buy_btn.pressed.connect(func(): get_tree().call_group("player", "toggle_buy"))

func get_movement() -> Vector2:
	return stick.get_axis()
