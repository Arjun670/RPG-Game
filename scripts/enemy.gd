extends CharacterBody2D

var speed = 40
var player_chase = false
var player = null

func _physics_process(delta):
	if player_chase and player != null: # Added null check for safety
		# This moves the enemy toward the player
		velocity = (player.position - position).normalized() * speed 
		
		if(player.position.x - position.x) < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
		
		$AnimatedSprite2D.play("walk")
	else:
		velocity = Vector2.ZERO # Stop moving when not chasing
		$AnimatedSprite2D.play("idle")
	
	move_and_slide() # Fixed: Added this so the enemy respects walls and collisions

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"): # Fixed: Only chase if the body is the player
		player = body
		player_chase = true
	
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.has_method("player"): # Fixed: Only stop if the body leaving is the player
		player = null
		player_chase = false

func enemy():
	pass
