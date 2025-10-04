extends Node2D

@export var ball_scene: PackedScene
@export var spawn_rate := 3         # spawn twice per second
@export var spawn_variance := 0.5
@export var ball_speed_min := 150.0
@export var ball_speed_max := 300.0
@export var spawn_height_range := Vector2(10,350) # screen height range

var red_speed = 1
var blue_speed = 1
var green_speed = 1


var base_size = 1.0

var timer := 2.0

func _process(delta):
	
	if get_tree().paused:
		return
		
		
	if Global.current_difficulty == Global.Difficulty.MODERATE:
		spawn_rate = 2.2
		
		red_speed = 1.1
		blue_speed = 0.9
		green_speed = 1.2
		
	elif Global.current_difficulty == Global.Difficulty.MEDIUM:
		spawn_rate = 1.5
		
		red_speed = 1.5
		blue_speed = 1.1
		green_speed = 1.7
		
	elif Global.current_difficulty == Global.Difficulty.HARD:
		spawn_rate = 1.0
		
		red_speed = 2.0
		blue_speed = 1.7
		green_speed = 2.2
		
	
	timer -= delta
	if timer <= 0.0:
		spawn_ball()
		spawn_ball()
		if  Global.current_difficulty == Global.Difficulty.HARD:
			spawn_ball()
		timer = spawn_rate + randf_range(-spawn_variance, spawn_variance)

func spawn_ball():
	if not ball_scene:
		return

	var ball = ball_scene.instantiate()
	
	# Random spawn position (left off-screen)
	var y_pos = randf_range(spawn_height_range.x, spawn_height_range.y)
	var spawn_x = -50   # just off the left side
	ball.position = Vector2(spawn_x, y_pos)

	# Random color and speed
	var type = ["red", "blue", "green"].pick_random()
	match type:
		"red":
			ball.modulate = Color.RED
			ball.speed = randf_range(ball_speed_max * red_speed, ball_speed_max * red_speed + 0.5)
			var size_factor = randf_range(0.5* base_size, 1.5 * base_size)
			ball.size = Vector2(size_factor,size_factor)
		"blue":
			ball.modulate = Color.BLUE
			ball.speed = randf_range(ball_speed_min * blue_speed + 0.2 , ball_speed_max * blue_speed + 0.2)
			var size_factor = randf_range(0.5* base_size, 1.5 * base_size)
			ball.size = Vector2(size_factor,size_factor)
			
		"green":
			ball.modulate = Color.GREEN
			ball.speed = randf_range(ball_speed_min * green_speed , ball_speed_min * green_speed)
			var size_factor = randf_range(0.5* base_size, 1.5 * base_size)
			ball.size = Vector2(size_factor,size_factor)

	# Direction: rightward (with a little vertical randomness)
	ball.direction = Vector2(1,0).normalized()

	get_tree().get_first_node_in_group("main").add_child(ball)
