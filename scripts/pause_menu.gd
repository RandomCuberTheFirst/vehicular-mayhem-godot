extends Node2D

@onready var main = get_tree().current_scene

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		main.close_menu()
	

func _on_save_and_quit_pressed() -> void:
	Globals.write_item_data_to_save("money", Globals.money)
	Globals.write_item_data_to_save("kills", Globals.points)
	Globals.write_item_data_to_save("invantory", Globals.invantory)
	get_tree().quit()


func _on_resume_pressed() -> void:
	main.close_menu()


func _on_settings_pressed() -> void:
	main.open_menu("res://scenes/menus/settings_menu.tscn")
