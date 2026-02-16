extends Area3D

func _on_body_entered(body):
	if body is Player:
		GLOBAL.score += 10
		queue_free()
