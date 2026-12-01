extends Node2D

@onready var main = get_tree().current_scene

@onready var items = Globals.invantory

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$money.text = "$" + str(Globals.money)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("build_menu"):
		# main.change_ui("res://scenes/userInterfaces/build_ui.tscn")
		close_build_menu()

func _on_lure_pressed() -> void:
	if Globals.money >= 30:
		Globals.money -= 30
		$money.text = "$" + str(Globals.money)
		items[1] += 1


func _on_shop_select_pressed() -> void:
	$invantoryMenu.hide()
	$shopMenu.show()


func _on_invantory_select_pressed() -> void:
	$shopMenu.hide()
	$invantoryMenu/lureLabel.text = str(int(items[1]))
	$invantoryMenu/turretLabel.text = str(int(items[3]))
	$invantoryMenu.show()


func _on_lure_place_pressed() -> void:
	if items[1]:
		items[1] -= 1
		main.change_ui("res://scenes/userInterfaces/build_ui.tscn")
		close_build_menu()

func close_build_menu():
	Globals.invantory = items
	main.close_menu()
