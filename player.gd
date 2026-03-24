extends CharacterBody2D

var velMov = 100
var fSalto = 200
var fGravedad = 400

func _physics_process(_delta):
	
	velocity.y += fGravedad*_delta
	
	if Input.is_action_pressed("derecha"):
		$detector.position.x = 18
		velocity.x = velMov
	
	elif Input.is_action_pressed("izq"):
		$detector.position.x = -18
		velocity.x = -velMov
		
	else:
		velocity.x = 0
	
	if is_on_floor():
		if Input.is_action_just_pressed("salto"):
			velocity.y = -fSalto
	
	move_and_slide()
	animaciones()

func _input(_event):
	if Input.is_action_just_pressed("atacar") and is_on_floor():
		set_physics_process(false)
		$AnimationPlayer.play("atack")
		await $AnimationPlayer.animation_finished
		set_physics_process(true)
		

func animaciones():
	if velocity.x > 0:
		$Sprite2D.flip_h = false
		$AnimationPlayer.play("run")
	elif velocity.x < 0:
		$Sprite2D.flip_h = true
		$AnimationPlayer.play("run")
	else:
		$AnimationPlayer.play("idle")
	
	if velocity.y < 0:
		$AnimationPlayer.play("jump")
	elif velocity.y > 0:
		$AnimationPlayer.play("fall")




func _on_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigos-estaticos"):
		body.dead()
