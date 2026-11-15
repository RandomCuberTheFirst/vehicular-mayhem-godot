extends Camera2D

@onready var player = $"../levelManager/player"
@onready var main = get_tree().current_scene
var t = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if get_tree().paused == true and main.get_child(3).get_child(0).get_child(0).name != "buildMenu" and main.get_child(3).get_child(0).get_child(0).name != "pause_menu":
		t += 0.003
		if t > 6.2831:
			t = 0
		
		# move in a circle
		position = Vector2(cos(t)*200,sin(t)*120)
		
	else:
		if player:
			position = player.position
