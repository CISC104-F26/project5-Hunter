extends Control

@onready var outcome = $Background/OutcomeText
# Variables
var current_hand 
var player_hand = null
var starting_wins = 0
var wins = 0
var victory_wins = 2
var disable_input = false
var disable_all_input = false

# Repeated Functions
func opp_img():
	if current_hand == 1:
		$SelectionImgs/RockOpp.show()
	elif current_hand == 2:
		$SelectionImgs/PaperOpp.show()
	elif current_hand == 3:
		$SelectionImgs/ScissorsOpp.show()

func img_reset():
	$SelectionImgs/RockSelect.hide()
	$SelectionImgs/PaperSelect.hide()
	$SelectionImgs/ScissorsSelect.hide()
	
func opp_img_reset():
	$SelectionImgs/RockOpp.hide()
	$SelectionImgs/PaperOpp.hide()
	$SelectionImgs/ScissorsOpp.hide()


func _ready() -> void:
	pass

# Delta Process
func _process(_delta: float) -> void:
	$Background/Total.text = str(wins) + "/2"
	if wins == victory_wins:
		disable_all_input = true
		await get_tree().create_timer(3).timeout
		$".".hide()
		$"../../Area2D/MeshInstance2D".hide()
		$"../../Area2D/Blockade/CollisionShape2D".set_deferred("disabled", true)
		
# Rock Button (1)
func _on_rock_button_pressed() -> void:
	if disable_all_input:
		pass
	elif disable_input:
		pass
	else:
		player_hand = 1
		img_reset()
		$Background/Confirm.show()
		$SelectionImgs/RockSelect.show()



# Paper Button (2)
func _on_paper_button_pressed() -> void:
	if disable_all_input:
		pass
	elif disable_input:
		pass
	else:
		player_hand = 2
		img_reset()
		$Background/Confirm.show()
		$SelectionImgs/PaperSelect.show()

# Scissors Button (3)
func _on_scissors_button_pressed() -> void:
	if disable_all_input:
		pass
	elif disable_input:
		pass
	else:
		player_hand = 3
		img_reset()
		$Background/Confirm.show()
		$SelectionImgs/ScissorsSelect.show()

# Confirm Button Pressed
func _on_confirm_pressed() -> void:
	if disable_all_input:
		pass
	# Generates num, Shows img
	else:
		current_hand = randi_range(1,3)
		opp_img_reset()
		opp_img()
		$Background/Confirm.hide()
		$Background/Clear.show()
		$Background/OutcomeText.show()
		disable_input = true
	
	# Rock Logic
	if player_hand == 1:
		if current_hand == 1:
			outcome.text = "Draw"
		elif current_hand == 2:
			outcome.text = "Loss"
			wins = starting_wins
		elif current_hand == 3:
			outcome.text = "Win"
			wins += 1

	# Paper Logic
	if player_hand == 2:
		if current_hand == 1:
			outcome.text = "Win"
			wins += 1
		elif current_hand == 2:
			outcome.text = "Draw"
		elif current_hand == 3:
			outcome.text = "Loss"
			wins = starting_wins

	# Scissors Logic
	if player_hand == 3:
		if current_hand == 1:
			outcome.text = "Loss"
			wins = starting_wins
		elif current_hand == 2:
			outcome.text = "Win"
			wins += 1
		elif current_hand == 3:
			outcome.text = "Draw"

# Clear Logic
func _on_clear_pressed() -> void:
	if disable_all_input:
		pass
	else:
		img_reset()
		opp_img_reset()
		$Background/Confirm.hide()
		$Background/Clear.hide()
		$Background/OutcomeText.text = ""
		disable_input = false
