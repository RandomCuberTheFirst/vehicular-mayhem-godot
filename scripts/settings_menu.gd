extends Node2D

@onready var main = get_tree().current_scene
@onready var crt = get_tree().current_scene.get_child(4)

func _ready() -> void:
	$musicVolume.set_value_no_signal(Globals.musicVol)
	$SFXVolume.set_value_no_signal(Globals.SFXVol)

func _on_check_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		$CRTon.text = "on"
		crt.show()
	else:
		$CRTon.text = "off"
		crt.hide()


func _on_back_pressed() -> void:
	if main.current_ui:
		main.open_menu("res://scenes/menus/pause_menu.tscn")
	else:
		main.open_menu("res://scenes/menus/start_menu.tscn")

func _on_music_volume_drag_ended(_value_changed: bool) -> void:
	Globals.musicVol = $musicVolume.value
	main.get_child(6).volume_linear = Globals.musicVol
	main.get_child(5).volume_linear = Globals.musicVol

func _on_sfx_volume_drag_ended(_value_changed: bool) -> void:
	Globals.SFXVol = $SFXVolume.value
