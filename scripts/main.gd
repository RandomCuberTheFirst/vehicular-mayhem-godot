extends Node2D

var current_menu = null
var current_scene = null
var current_ui = null

@onready var level_manager = $levelManager
@onready var menu_manager = $menuManager/menuManager
@onready var ui_manager = $gameUi

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("2aacff"))
	open_menu("res://scenes/menus/start_menu.tscn")
	set_level("res://scenes/levels/level_1.tscn")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		open_menu("res://scenes/menus/pause_menu.tscn")

func open_menu(menu_path: String):
	if current_menu:
		current_menu.queue_free()
		current_menu = null
	var new_menu_scene = load(menu_path)
	current_menu = new_menu_scene.instantiate()
	menu_manager.add_child(current_menu)
	get_tree().paused = true
	$backgroundMusic.playing = false
	$menuMusic.playing = true

func is_menu_open():
	if current_menu:
		return true
	else:
		return false

func close_menu():
	if current_menu:
		get_tree().paused = false
		current_menu.queue_free()
		current_menu = null
		$menuMusic.playing = false
		$backgroundMusic.playing = true

func set_level(scene_path):
	if $levelManager/player:
		var player = $levelManager/player
		player.position = Vector2(0,0)
	if current_scene:
		current_scene.queue_free()
		current_scene = null
	var new_scene = load(scene_path)
	current_scene = new_scene.instantiate()
	level_manager.add_child(current_scene)

# switch between sandbox and survival
func change_ui(menu_path: String):
	if current_ui:
		current_ui.queue_free()
		current_ui = null
	var new_ui_scene = load(menu_path)
	current_ui = new_ui_scene.instantiate()
	ui_manager.add_child(current_ui)

func add_player():
	if get_node_or_null("levelManager/player"):
		$levelManager/player.queue_free()
	else:
		var new_player = load("res://assets/player/player.tscn")
		var current_player = new_player.instantiate()
		level_manager.add_child(current_player)

func place_item(item_path: String, target_position: Vector2):
	var new_item = load(item_path)
	var item = new_item.instantiate()
	$levelManager/builds.add_child(item)
	item.global_position = $Camera2D.global_position + ((target_position - Vector2(512, 384))/4)
	print("tp")
	print((target_position - Vector2(512, 384))/10)
	print("gp")
	print($Camera2D.global_position)
