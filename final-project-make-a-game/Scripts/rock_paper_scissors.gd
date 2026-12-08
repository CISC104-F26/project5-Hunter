extends Control

@onready var outcome = $OutcomeText
# Variables
var current_hand
var player_hand

# randi_range(1,3)



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



# Rock Button (1)
func _on_rock_button_pressed() -> void:
	current_hand = randi_range(1,3)
	if current_hand == 3:
		outcome.text = "You Won!"

	elif current_hand == 1:
		outcome.text = "Draw"

	elif current_hand == 2:
		outcome.text = "You Lost"

# Paper Button (2)
func _on_paper_button_pressed() -> void:
	current_hand = randi_range(1,3)
	if current_hand == 1:
		outcome.text = "You Won!"

	elif current_hand == 2:
		outcome.text = "Draw"

	elif current_hand == 3:
		outcome.text = "You Lost"

# Scissors Button (3)
func _on_scissors_button_pressed() -> void:
	current_hand = randi_range(1,3)
	if current_hand == 2:
		outcome.text = "You Won!"

	elif current_hand == 3:
		outcome.text = "Draw"

	elif current_hand == 1:
		outcome.text = "You Lost"
