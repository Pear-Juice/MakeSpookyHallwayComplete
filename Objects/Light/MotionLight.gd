extends Node

@export var light : OmniLight3D
@export var motion_activate : bool
@export var energy : float
@export var flicker_frequency : int

var is_on : bool

func _ready() -> void:
	if !motion_activate:
		turn_on()

func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D && motion_activate:
		turn_on()

func _on_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D && motion_activate:
		turn_off()

func turn_on():
	var tween = create_tween()
	tween.tween_property(light, "light_energy", energy, .03)
	tween.tween_property(light, "light_energy", 0, .03)
	tween.tween_property(light, "light_energy", energy, .03)
	tween.tween_property(light, "light_energy", 0, .03)
	tween.tween_property(light, "light_energy", energy, .03)
	is_on = true

func turn_off():
	is_on = false
	
	var tween = create_tween()
	tween.tween_property(light, "light_energy", energy, .03)
	tween.tween_property(light, "light_energy", 0, .03)
	tween.tween_property(light, "light_energy", energy, .03)
	tween.tween_property(light, "light_energy", 0, .03)
	tween.tween_property(light, "light_energy", energy, .03)
	tween.tween_property(light, "light_energy", 0, .03)

var tick : int
func _physics_process(delta: float) -> void:
	if is_on && tick % randi_range(1,flicker_frequency) == 0:
		var tween = create_tween()
		tween.tween_property(light, "light_energy", energy/2, .05)
		tween.tween_property(light, "light_energy", energy, .05)
		
	tick += 1
	
	
