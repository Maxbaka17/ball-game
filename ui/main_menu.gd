extends Control


func _on_play_pressed():
	if Global.current_state == Global.GameState.MENU:
		Global.current_state = Global.GameState.PLAYING
		#self.visible = false
		get_tree().change_scene_to_file("res://main/main.tscn")
