extends CanvasLayer

@onready var score = $score
@onready var speed = $speed
@onready var money = $money
@onready var main = get_tree().current_scene
var tutorial_done = false

func _ready() -> void:
	if Globals.read_item_in_save("tutorial_complete"):
		tutorial_done = true
		$Control/moveControl.hide()

func _process(_delta: float) -> void:
	score.text = str(Globals.points) + " kills"
	money.text = "$" + str(Globals.money)
	if Globals.speed < 100:
		if Globals.speed < 10:
			speed.text = "00" + str(int(floor(Globals.speed))) + " MPH"
		else:
			speed.text = "0" + str(int(floor(Globals.speed))) + " MPH"
	else:
		speed.text = str(int(floor(Globals.speed))) + " MPH"
	$Arrow.rotation_degrees = Globals.speed/100.0*180.0-90.0
	
	if Input.is_action_just_pressed("build_menu"):
		if $Control/build.visible:
			Globals.write_item_data_to_save("tutorial_complete", 1)
		main.open_menu("res://scenes/menus/build_menu.tscn")
	
	if not tutorial_done:
		tutorial()
	
		
	
func tutorial():
	if $Control/moveControl.visible and Globals.speed > 50:
		$Control/moveControl.hide()
		$Control/colectMoney.show()
	if $Control/colectMoney.visible and Globals.money >= 30:
		$Control/colectMoney.hide()
		$Control/build.show()
	if $Control/build.visible and Input.is_action_just_pressed("build_menu"):
		$Control/build.hide()
		tutorial_done = true
		Globals.write_item_data_to_save("tutorial_complete", 1)
