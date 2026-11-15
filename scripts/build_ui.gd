extends CanvasLayer

@onready var score = $score
@onready var speed = $speed
@onready var money = $money
@onready var item = $item
@onready var main = get_tree().current_scene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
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
	
	item.position = get_viewport().get_mouse_position()
	
	if Input.is_action_just_pressed("build_menu"):
		main.open_menu("res://scenes/menus/build_menu.tscn")
		
	if Input.is_action_just_pressed("place"):
		main.place_item("res://scenes/items/lure.tscn", get_viewport().get_mouse_position())
		main.change_ui("res://scenes/userInterfaces/survival_ui.tscn")
