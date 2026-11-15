extends Node

var points = 0
var speed = 0.0
var money = 0
var hospitalPos = Vector2(364.0, -218.0)
var people = 0
var MAX_PEOPLE = 20
var current_save = null

func read_complete_save():
	var save_file = FileAccess.open("res://saves/save" + current_save + ".json", FileAccess.READ)
	if not save_file:
		print("couldn't find save file for complete read")
	var parsed_result = JSON.parse_string(save_file.get_as_text())
	save_file.close()
	return parsed_result

func read_item_in_save(item):
	var save_file = FileAccess.open("res://saves/save" + current_save + ".json", FileAccess.READ)
	if not save_file:
		print("couldn't find save file for read item")
	var parsed_result = JSON.parse_string(save_file.get_as_text())
	save_file.close()
	if parsed_result[item]:
		return parsed_result[item]
	else:
		print("kirk kirk kirk yourself")
		return 0
	
func write_item_data_to_save(item, item_data):
	var save_file = FileAccess.open("res://saves/save" + current_save + ".json", FileAccess.READ_WRITE)
	if not save_file:
		print("couldn't find save file to write item data")
	var parsed_result = JSON.parse_string(save_file.get_as_text())
	if not parsed_result[item]:
		print("could not find item " + str(item))
	parsed_result[item] = item_data
	#print(parsed_result)
	save_file.seek(0)
	save_file.store_string(JSON.stringify(parsed_result))
	save_file.resize(save_file.get_position())
	save_file.close()
	
