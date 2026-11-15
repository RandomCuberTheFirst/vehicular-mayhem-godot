extends Node2D

var person = null


func _on_area_2d_body_entered(body: Node2D) -> void:
	person = body
	person.attracted = true
	person.lurePos = position
	#person.get_node($"warningRadius/CollisionShape2D").scale = 0.5


func _on_area_2d_body_exited(body: Node2D) -> void:
	if person:
		person.attracted = false
		person = null
