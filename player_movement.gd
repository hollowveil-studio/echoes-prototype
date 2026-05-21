extends CharacterBody2D

@onready var gpu_particles_2d = $GPUParticles2D
@export var speed = 400

func get_input():
	var input_direction = Input.get_vector("left","right","up","down")
	velocity = input_direction * speed 
	
func _physics_process(delta):
	get_input()
	move_and_slide()

func dash():
	var tween = get_tree().create_tween()
	tween.tween_property(self,"position", position + velocity * 1.5, 0.45)

func _input(event):
	if event.is_action_pressed("dash"):
		dash()
		gpu_particles_2d.emitting = true
	if event.is_action_released("dash"):
		gpu_particles_2d.emitting = false
