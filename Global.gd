extends Node

enum GameState { MENU, PLAYING, PAUSED, GAME_OVER }
enum Difficulty {NORMAL ,MODERATE, MEDIUM, HARD}

var current_state = GameState.MENU
var current_difficulty = Difficulty.NORMAL

var score = 0
