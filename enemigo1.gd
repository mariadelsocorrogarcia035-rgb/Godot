extends CharacterBody2D

var velocidad = 50

func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	$AnimatedSprite2D.flip_h = true
	
func _physics_process(_delta: float) -> void:
	
	if $RayCast2D.is_colliding():
		var body = $RayCast2D.get_collider()
		if body.is_in_group("player"):
			$AnimatedSprite2D.play("atack")
			velocity.x = -velocidad
	else:
		$AnimatedSprite2D.play("idle")
		velocity.x = 0
		
	
	move_and_slide()


func dead():
	set_physics_process(false)
	$AnimatedSprite2D.play("dead")
	await $AnimatedSprite2D.animation_finished
	queue_free()
	
