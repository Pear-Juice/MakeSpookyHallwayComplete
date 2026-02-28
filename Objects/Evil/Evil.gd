extends Node3D

var animation_player : AnimationPlayer

var player : CharacterBody3D

var chase : bool

func _ready() -> void:
	animation_player = get_child(1)
	animation_player.play("Default")

func rise(body : Node):
	if body is CharacterBody3D:
		player = body
		animation_player.play("Rise")
		await animation_player.animation_finished
		animation_player.play("BeginRun")
		await animation_player.animation_finished
		animation_player.play("Run")
		chase = true

func _physics_process(_delta: float) -> void:
	if chase: 
		global_position = global_position.move_toward(player.global_position, .1)
		if global_position.distance_to(player.global_position) < 1:
			chase = false
