extends Node2D

@onready var score_timer = $Score_Timer
@onready var score_label = $score_label

var score =0
var difficulty_timer = 0.0

func _ready():
	score_timer.start()

func _physics_process(delta):
	score_label.text = str(score)
	difficulty_set(delta)
	
func difficulty_set(delta):
	if Global.current_state == Global.GameState.PLAYING:
		difficulty_timer += delta
		if difficulty_timer < 10.0:
			Global.current_difficulty = Global.Difficulty.NORMAL
		
		if difficulty_timer > 20.0:
			Global.current_difficulty = Global.Difficulty.MODERATE
			
		if difficulty_timer > 30.0:
			Global.current_difficulty = Global.Difficulty.MEDIUM
			
		if difficulty_timer > 40.0:
			Global.current_difficulty = Global.Difficulty.HARD
	
		if Input.is_action_just_pressed("1"):
			difficulty_timer = 45.0
func _on_score_timer_timeout():
	score += 1
	Global.score = score
	score_timer.start()
