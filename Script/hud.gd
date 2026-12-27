extends CanvasLayer

class_name HUD

@onready var player_score_label: Label = $PlayerScore
@onready var computer_score_label: Label = $ComputerScore

func update_score(player_score : int, computer_score : int):
	player_score_label.text = "Player : " + str(player_score)
	computer_score_label.text = "Computer : " + str(computer_score)
