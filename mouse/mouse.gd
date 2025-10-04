extends Area2D

@onready var sprite_2d = $Sprite2D

func _physics_process(delta):
	
	if Global.current_state == Global.GameState.PLAYING:
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
		sprite_2d.visible = true
		self.global_position = get_global_mouse_position()

	
	elif Global.current_state == Global.GameState.GAME_OVER:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		


func _on_area_entered(area):
	if area.is_in_group("ball"):
		Global.current_state = Global.GameState.GAME_OVER
		get_tree().paused = true
		
