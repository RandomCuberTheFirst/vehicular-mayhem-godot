extends CharacterBody2D

const sprite = ["blake", "bob", "karen", "kate"]
const SPEED = 60.0
const BLOOD = preload("res://scenes/blood.tscn")
var bleedout = false
var direction: Vector2
var scared = false
var attracted = false

var player = null
var lurePos = null

@onready var character = sprite[randi_range(0,3)]
@onready var animSprite = $AnimatedSprite2D
@onready var global = $"/root/Globals"
@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D
@onready var wander_point = global_position
@onready var attract_effect = $attract_effect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animSprite.play(character + "I")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#movement and movement styles
	if not bleedout and not player:
		if scared:
			if attract_effect.emitting:
				attract_effect.emitting = false
			run_away(delta)
		elif attracted:
			if not attract_effect.emitting:
				attract_effect.emitting = true
			attraction(delta)
		else:
			if attract_effect.emitting:
				attract_effect.emitting = false
			wander(delta)
	else:
		velocity *= 0.9
	
	if navigation_agent_2d.is_target_reached() == false:
		velocity = velocity.lerp(direction * SPEED, delta)
	
	#animation
	if animSprite.animation != character + "D":
		if is_moving():
			if animSprite.animation != character + "W":
				animSprite.play(character + "W")
		elif animSprite.animation == character + "W":
			animSprite.play(character + "I")
	
	#blood
	if animSprite.get_self_modulate() == Color(0.925, 0.0, 0.18, 1.0):
		if not bleedout:
			if is_moving():
				add_blood()
	
	move_and_slide()

# navigation
func attraction(delta):
	navigation_agent_2d.target_position = lurePos
	direction = global_position.direction_to(navigation_agent_2d.get_next_path_position())
	if navigation_agent_2d.is_target_reached() == false:
		velocity = velocity.lerp(direction * SPEED*0.5, delta)

func run_away(delta):
	navigation_agent_2d.target_position = global.hospitalPos
	direction = global_position.direction_to(navigation_agent_2d.get_next_path_position())
	if navigation_agent_2d.is_target_reached() == false:
		velocity = velocity.lerp(direction * SPEED, delta)

func wander(delta):
	var minX = -20
	var maxX = 20
	var minY = -20
	var maxY = 20
	navigation_agent_2d.target_position = wander_point
	direction = global_position.direction_to(navigation_agent_2d.get_next_path_position())
	if navigation_agent_2d.is_target_reached() == false:
		if $right.is_colliding() or $left.is_colliding() or $up.is_colliding() or $down.is_colliding(): 
			if $up.is_colliding():
				minY = 0
			else:
				minY = -20
			if $down.is_colliding():
				maxY = 0
			else:
				maxY = 20
			if $right.is_colliding():
				maxX = 0
			else:
				maxX = 20
			if $left.is_colliding():
				minX = 0
			else:
				minX = -20
			wander_point = global_position + Vector2(randi_range(minX,maxX),(randi_range(minY,maxY)))
		velocity = velocity.lerp(direction * (SPEED*0.1), delta)
	else:
		if $up.is_colliding():
			minY = 0
		else:
			minY = -20
		if $down.is_colliding():
			maxY = 0
		else:
			maxY = 20
		if $right.is_colliding():
			maxX = 0
		else:
			maxX = 20
		if $left.is_colliding():
			minX = 0
		else:
			minX = -20
		wander_point = global_position + Vector2(randi_range(minX,maxX),(randi_range(minY,maxY)))

# blood effect
func add_blood():
	bleedout = true
	var blud = BLOOD.instantiate()
	blud.position = position
	get_parent().add_child(blud)
	await get_tree().create_timer(0.1).timeout
	bleedout = false

func is_moving():
	if velocity != Vector2(0,0):
		return true
	else:
		return false

# hit death
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body:
		player = body
		animSprite.set_self_modulate(Color(0.925, 0.0, 0.18, 1.0))
		velocity = player.velocity*1.5
		global.points += 1
		global.money += 10
		animSprite.animation = character + "D"
		var scream = "scream" + str(randi_range(1, 3))
		get_node(scream).volume_linear *= Globals.SFXVol
		get_node(scream).playing = true
		await get_tree().create_timer(1).timeout
		queue_free()
		global.people -= 1

func _on_area_2d_body_exited(_body: Node2D) -> void:
	player = null

# enter hospital
func _on_hospital_area_entered(_area: Area2D) -> void:
	global.people -= 1
	queue_free()

# run when person killed
	# detect person killed near by
func _on_warning_radius_body_entered(_body: Node2D) -> void:
	scared = true
