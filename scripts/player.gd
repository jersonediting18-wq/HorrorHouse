extends CharacterBody3D

@export var speed:=5.0

func _physics_process(delta):
	var input=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	var dir=(transform.basis*Vector3(input.x,0,input.y)).normalized()
	velocity.x=dir.x*speed
	velocity.z=dir.z*speed
	move_and_slide()
