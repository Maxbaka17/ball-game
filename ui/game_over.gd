extends Control


func _physics_process(delta):
	if Global.current_state == Global.GameState.GAME_OVER:
		self.visible = true
		
	else:
		self.visible = false


func _on_play_again_pressed():
	get_tree().paused = false
	Global.current_state = Global.GameState.PLAYING
	self.visible = false

	get_tree().change_scene_to_file("res://main/main.tscn")


func _on_main_menu_pressed():
	get_tree().paused = false
	Global.current_state = Global.GameState.MENU
	self.visible = false

	get_tree().change_scene_to_file("res://ui/main_menu.tscn")
