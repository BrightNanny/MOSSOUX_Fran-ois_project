extends Control

@onready var paper_button: Button = $PlayerChoices/Paper
@onready var stone_button: Button = $PlayerChoices/Stone
@onready var scissors_button: Button = $PlayerChoices/Scissors
@onready var go_questions: Button = $GoQuestions
@onready var ordinator_choice_text: Label = $OrdinatorChoiceText

@export var possible_choices : Array[String]
var player_score: int = 0
var computer_score : int = 0

var player_choice : String
var computer_choice : String

signal add_score(player_score : int, computer_score : int)

func player_choose_paper(score_to_add : int = 1):
	
	player_choice = possible_choices[0]
	computer_choice = possible_choices.pick_random()
	ordinator_choice_text.text = computer_choice + "!"

	if (player_choice == possible_choices[0] and computer_choice == possible_choices[0]):
		player_score += 0
		computer_score += 0
		add_score.emit(player_score, computer_score)
	
	if (player_choice == possible_choices[0] and computer_choice == possible_choices[1]):
		player_score += score_to_add
		computer_score += 0
		add_score.emit(player_score, computer_score)
	
	if (player_choice == possible_choices[0] and computer_choice == possible_choices[2]):
		player_score += 0
		computer_score += score_to_add
		add_score.emit(player_score, computer_score)

func player_choose_stone(score_to_add : int = 1):
	
	player_choice = possible_choices[1]
	computer_choice = possible_choices.pick_random()
	ordinator_choice_text.text = computer_choice + "!"
	
	if (player_choice == possible_choices[1] and computer_choice == possible_choices[0]):
		player_score += 0
		computer_score += score_to_add
		add_score.emit(player_score, computer_score)
	
	if (player_choice == possible_choices[1] and computer_choice == possible_choices[1]):
		player_score += 0
		computer_score += 0
		add_score.emit(player_score, computer_score)
	
	if (player_choice == possible_choices[1] and computer_choice == possible_choices[2]):
		player_score += score_to_add
		computer_score += 0
		add_score.emit(player_score, computer_score)

func player_choose_scissors(score_to_add : int = 1):
	
	player_choice = possible_choices[2]
	computer_choice = possible_choices.pick_random()
	ordinator_choice_text.text = computer_choice + "!"
	
	if (player_choice == possible_choices[2] and computer_choice == possible_choices[0]):
		player_score += score_to_add
		computer_score += 0
		add_score.emit(player_score, computer_score)
	
	if (player_choice == possible_choices[2] and computer_choice == possible_choices[1]):
		player_score += 0
		computer_score += score_to_add
		add_score.emit(player_score, computer_score)
	
	if (player_choice == possible_choices[2] and computer_choice == possible_choices[2]):
		player_score += 0
		computer_score += 0
		add_score.emit(player_score, computer_score)

func turn_play():
	paper_button.pressed.connect(player_choose_paper)
	stone_button.pressed.connect(player_choose_stone)
	scissors_button.pressed.connect(player_choose_scissors)
