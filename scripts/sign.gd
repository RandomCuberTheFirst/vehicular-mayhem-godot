extends Sprite2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$Node2D.show()


func _on_area_2d_body_exited(_body: Node2D) -> void:
	$Node2D.hide()
