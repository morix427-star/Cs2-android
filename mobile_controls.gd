extends CanvasLayer
func _ready():
	$FireButton.button_down.connect(func(): Input.action_press("shoot"))
	$FireButton.button_up.connect(func(): Input.action_release("shoot"))
	$ReloadButton.pressed.connect(func(): get_tree().call_group("player", "reload"))
	$BuyButton.pressed.connect(func(): get_tree().call_group("player", "toggle_buy"))
