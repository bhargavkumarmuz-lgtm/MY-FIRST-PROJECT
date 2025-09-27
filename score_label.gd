extends Node

var score: int = 0

func add_score(points: int = 1):
	score += points
	update_score_label()

func update_score_label():
	var label = $CanvasLayer/ScoreLabel  
	label.text = str(score)
#halfwork
