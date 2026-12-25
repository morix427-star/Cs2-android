extends Node3D
@onready var player := $Player
@onready var hud := $HUD
@onready var rm := $RoundManager
@onready var shop := $BuyMenu
@onready var mobile := $MobileControls
func _ready():
	hud.player = player; hud.rm = rm
	rm.round_started.connect(hud._on_round_started)
	rm.round_ended.connect(hud._on_round_ended)
	rm.score_changed.connect(hud._on_score_changed)
	rm.money_changed.connect(func(m): hud.money += m)
	rm.start_round()
