extends Area3D

func _on_body_entered(body):
	if body is Player:
		GLOBAL.lives -= 1

		if GLOBAL.lives <= 0:
			get_tree().reload_current_scene()
