extends Control

@onready var main = get_tree().current_scene

func _on_save_1_pressed() -> void:
	Globals.current_save = "1"
	if not Globals.is_save_file():
		Globals.initialize_new_save()
	print("I am reading complete save let's see if it works or if I should kill myself")
	print(Globals.read_complete_save())
	print("Now lets read money")
	print(Globals.read_item_in_save("money"))
	Globals.money = int(Globals.read_item_in_save("money"))
	Globals.points = int(Globals.read_item_in_save("kills"))
	Globals.invantory = Globals.read_item_in_save("invantory")
	main.change_ui("res://scenes/userInterfaces/survival_ui.tscn")
	main.close_menu()

func _on_save_2_pressed() -> void:
	Globals.current_save = "2"
	if not Globals.is_save_file():
		Globals.initialize_new_save()
	print("I am reading complete save let's see if it works or if I should kill myself")
	print(Globals.read_complete_save())
	print("Now lets read money")
	print(Globals.read_item_in_save("money"))
	Globals.money = int(Globals.read_item_in_save("money"))
	Globals.points = int(Globals.read_item_in_save("kills"))
	Globals.invantory = Globals.read_item_in_save("invantory")
	main.change_ui("res://scenes/userInterfaces/survival_ui.tscn")
	main.close_menu()
