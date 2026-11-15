extends Node2D

@onready var main = get_tree().current_scene
@onready var crt = get_tree().current_scene.get_child(4)

func _on_check_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		$CRTon.text = "on"
		crt.show()
	else:
		$CRTon.text = "off"
		crt.hide()


func _on_back_pressed() -> void:
	main.open_menu("res://scenes/menus/start_menu.tscn")
