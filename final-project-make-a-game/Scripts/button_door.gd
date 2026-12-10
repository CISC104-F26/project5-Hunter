extends Area2D

# Collected Buttons
var button_1 = false
var button_2 = false
var button_3 = false
var button_4 = false
var button_5 = false
var button_6 = false
var button_7 = false
# Other Variables
var db = true
var player_at = false
var target_location
var total_buttons = 7
@onready var collection_ui = $"../../Player/CollectionUI/CollectionUIBox"
@onready var collection_ui_text = $"../../Player/CollectionUI/CollectionUIBox/CollectionUIText"

# Repeated Functions
func collection_tween():
	var tween = create_tween()
	tween.tween_property(collection_ui, "position:x", 750, 1.0).set_trans(Tween.TRANS_SINE)
	tween.tween_property(collection_ui, "position:x", 750, 2.0)
	tween.tween_property(collection_ui, "position:x", 1200, 1.0).set_trans(Tween.TRANS_SINE)	
func button_get():
	total_buttons -= 1
	collection_ui_text.text = "You found a button for Rainbow Rock"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and player_at and button_1 and button_2 and button_3 and button_4:
		print("interacted")
		$"../../Player".position = Vector2(target_location)


func _on_body_entered(_body: Node2D) -> void:
	player_at = true
	target_location = Vector2(-4085,-4015)
	if button_1 and button_2 and button_3 and button_4:
		$InteractPrompt.mesh.text = "press E to enter"
		$InteractPrompt.show()
	else:
		$InteractPrompt.mesh.text = "You need " + str(total_buttons) + " more buttons"
		$InteractPrompt.show()
func _on_body_exited(_body: Node2D) -> void:
	player_at = false
	$InteractPrompt.hide()
	

# Buttons
func _on_button_1_body_entered(_body: Node2D) -> void:
	if not button_1:
		button_1 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter1".modulate = Color(0.0, 0.754, 0.0, 1.0)
func _on_button_2_body_entered(_body: Node2D) -> void:
	if not button_2:
		button_2 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter2".modulate = Color(0.0, 0.754, 0.0, 1.0)
func _on_button_3_body_entered(_body: Node2D) -> void:
	if not button_3:
		button_3 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter3".modulate = Color(0.0, 0.754, 0.0, 1.0)
func _on_button_4_body_entered(_body: Node2D) -> void:
	if not button_4:
		button_4 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter4".modulate = Color(0.0, 0.754, 0.0, 1.0)
func _on_button_5_body_entered(_body: Node2D) -> void:
	if not button_5:
		button_5 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter5".modulate = Color(0.0, 0.754, 0.0, 1.0)
func _on_button_6_body_entered(_body: Node2D) -> void:
	if not button_6:
		button_6 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter6".modulate = Color(0.0, 0.754, 0.0, 1.0)
func _on_button_7_body_entered(_body: Node2D) -> void:
	if not button_7:
		button_7 = true
		button_get()
		collection_tween()
		$"../../Meshes/ButtonCounter7".modulate = Color(0.0, 0.754, 0.0, 1.0)
