extends CharacterBody2D

	# Variables
var db = true

@onready var collection_ui = $CollectionUI/CollectionUIBox
@onready var collection_ui_text = $CollectionUI/CollectionUIBox/CollectionUIText

	# Movement Var/Const's
const SECOND = 1.0
const ORIGINAL_SPEED = 600.0
const JUMP_VELOCITY = -1000.0
const ORIGINAL_RESET_TIME = 0
const RESET_COOLDOWN = 2.0
var speed = 600.0
var boosted_speed = 1200.0
var movement_enabled = false
var reset_time = 0.0

	# Collection
var collected = 0
var collected_normanly_rock = false
var collected_flipped_rock = false
var collected_speed_rock = false
var collected_rainbow_rock = false
var collected_rock_paper_scissors_rock = false
var collected_rock_rockson = false

""" ===== Repeated Functions Below ===== Repeated Functions Below ===== Repeated Functions Below ===== """
func confirmation():
	$GameUi/LineEdit.modulate = Color(0.247, 0.765, 0.0, 1.0)
	await get_tree().create_timer(1).timeout
	$GameUi/LineEdit.modulate = Color(1.0, 1.0, 1.0, 1.0)	
func collection_tween():
	var tween = create_tween()
	tween.tween_property(collection_ui, "position:x", 750, 1.0).set_trans(Tween.TRANS_SINE)
	tween.tween_property(collection_ui, "position:x", 750, 2.0)
	tween.tween_property(collection_ui, "position:x", 1200, 1.0).set_trans(Tween.TRANS_SINE)

""" ===== Default player movement ===== Default player movement ===== Default player movement ===== """
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor() and movement_enabled:
		velocity.y = JUMP_VELOCITY

	# Handle movement
	var direction := Input.get_axis("left", "right")
	if direction and movement_enabled:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		
	# Handle Reset Logic
	if reset_time >= RESET_COOLDOWN:
		position = Vector2(575,323)
		print ("reset worked")
		reset_time = ORIGINAL_RESET_TIME
	else:
		if Input.is_action_pressed("reset"):
			reset_time = reset_time + SECOND * delta
	# Handle Reset Resetting
	if Input.is_action_just_released("reset"):
		reset_time = ORIGINAL_RESET_TIME
	
	move_and_slide()
	
# Handles Speed Booster
func _on_speed_booster_body_entered(_body: Node2D) -> void:
	speed = boosted_speed
func _on_speed_booster_body_exited(_body: Node2D) -> void:
	speed = ORIGINAL_SPEED



""" ===== Rock Collecting Scripts Below ===== Rock Collecting Scripts Below ===== Rock Collecting Scripts Below ===== """

# Handles rock 1
func _on_normanly_rock_body_entered(_body: Node2D) -> void:
	if not collected_normanly_rock:
		$"Index/Background/RockLabel1".color = Color(0.0, 0.706, 0.0, 1.0)
		collection_tween()
		collection_ui_text.text = ("You found Normanly Rock")
		collected += 1
		collected_normanly_rock = true
		# Prevents recollect from appearing instantly
		db = false
		await get_tree().create_timer(5).timeout
		db = true


	# Handles recollect text
	elif db:
		db = false
		collection_tween()
		collection_ui_text.text = ("You already found Normanly Rock")
		await get_tree().create_timer(5).timeout
		db = true
	else:
		pass

# Handles rock 2
func _on_flipped_rock_body_entered(_body: Node2D) -> void:
	if not collected_flipped_rock:
		$Index/Background/RockLabel2.color = Color(0.0, 0.706, 0.0, 1.0)
		collection_tween()
		collection_ui_text.text = ("You found Flipped Rock")
		collected += 1
		collected_flipped_rock = true
		# Prevents recollect from appearing instantly
		db = false
		await get_tree().create_timer(5).timeout
		db = true
		
	# Handles recollect text
	elif db:
		db = false
		collection_tween()
		collection_ui_text.text = ("You already found Flipped Rock")
		await get_tree().create_timer(5).timeout
		db = true
	else:
		pass

# Handles rock 3
func _on_speed_rock_body_entered(_body: Node2D) -> void:
	if not collected_speed_rock:
		$Index/Background/RockLabel3.color = Color(0.0, 0.706, 0.0, 1.0)
		collection_tween()
		collection_ui_text.text = ("You found Speed Rock 4")
		collected += 1
		collected_speed_rock = true
		# Prevents recollect from appearing instantly
		db = false
		await get_tree().create_timer(5).timeout
		db = true
		
	# Handles recollect text
	elif db:
		db = false
		collection_tween()
		collection_ui_text.text = ("You already found Speed Rock 4")
		await get_tree().create_timer(5).timeout
		db = true
	else:
		pass

# Handels rock 4
func _on_rainbow_rock_body_entered(_body: Node2D) -> void:
	if not collected_rainbow_rock:
		$Index/Background/RockLabel4.color = Color(0.0, 0.706, 0.0, 1.0)
		collection_tween()
		collection_ui_text.text = ("You found Rainbow Rock")
		collected += 1
		collected_rainbow_rock = true
		# Prevents recollect from appearing instantly
		db = false
		await get_tree().create_timer(5).timeout
		db = true
		
	# Handles recollect text
	elif db:
		db = false
		collection_tween()
		collection_ui_text.text = ("You already found Rainbow Rock")
		await get_tree().create_timer(5).timeout
		db = true
	else:
		pass

# Handels rock 5
func _on_rock_paper_scissors_rock_body_entered(_body: Node2D) -> void:
	if not collected_rock_paper_scissors_rock:
		$Index/Background/RockLabel5.color = Color(0.0, 0.706, 0.0, 1.0)
		collection_tween()
		collection_ui_text.text = ("You found Rock Paper Scissors Rock")
		collected += 1
		collected_rock_paper_scissors_rock = true
		# Prevents recollect from appearing instantly
		db = false
		await get_tree().create_timer(5).timeout
		db = true
		
	# Handles recollect text
	elif db:
		db = false
		collection_tween()
		collection_ui_text.text = ("You already found Rock Paper Scissors Rock")
		await get_tree().create_timer(5).timeout
		db = true
	else:
		pass



# Handles rock 6
func _on_rock_rockson_body_entered(_body: Node2D) -> void:
	if not collected_rock_rockson:
		$Index/Background/RockLabel6.color = Color(0.0, 0.706, 0.0, 1.0)
		collection_tween()
		collection_ui_text.text = ("You found Rock The Rock Rockson")
		collected += 1
		collected_rock_rockson = true
		# Prevents recollect from appearing instantly
		db = false
		await get_tree().create_timer(5).timeout
		db = true
		
	# Handles recollect text
	elif db:
		db = false
		collection_tween()
		collection_ui_text.text = ("You already found Rock The Rock Rockson")
		await get_tree().create_timer(5).timeout
		db = true
	else:
		pass



""" ===== UI Functions Below ===== UI Functions Below ===== UI Functions Below ===== """
# Handles index button
func _on_index_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		$Index.show()
		$GameUi/IndexButton/IndexButtonLabel.text = ("Close")
	if not toggled_on:
		$Index.hide()
		$GameUi/IndexButton/IndexButtonLabel.text = ("Rock-Dex")

# Handles menu button
func _on_menu_button_pressed() -> void:
	movement_enabled = true
	$Menu.hide()

""" ===== Text Code Functions Below ===== Text Code Functions Below ===== Text Code Functions Below ===== """

# Handles auto-reset, frozen player, case warning
func _on_line_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		movement_enabled = false
		$GameUi/LineEdit/CaseWarning.show()
	if not toggled_on:
		movement_enabled = true
		$GameUi/LineEdit.text = ("")
		$GameUi/LineEdit/CaseWarning.hide()

# Handles text answers
func _on_line_edit_text_submitted(new_text: String) -> void:
	if new_text == "bingus":
		await confirmation()
		# Correct answer handling
		$"../StaticBodyFolder/JailCell/CollisionShape2D".set_deferred("disabled", true)
		$"../StaticBodyFolder/JailCell/MeshInstance2D".hide()

	elif new_text == "Dingus":
		await confirmation()
		
		# Correct answer handling
		pass

	elif new_text == "Flamingus":
		await confirmation()
		
		# Correct answer handling
		pass

	elif new_text == "shmingus":
		await confirmation()
			
		# Correct answer handling
		pass


	else:
		# Incorrect answer handling
		$GameUi/LineEdit.modulate = Color(1.0, 0.28, 0.147, 1.0)
		$GameUi/LineEdit.text = ("Incorrect...")
		await get_tree().create_timer(.5).timeout
		$GameUi/LineEdit.modulate = Color(1.0, 1.0, 1.0, 1.0)
		$GameUi/LineEdit.text = ("")


func _on_area_2d_body_entered(body: Node2D) -> void:
	$RockPaperScissors.show()
	
