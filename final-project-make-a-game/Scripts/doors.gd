extends Node

var player_at = false
var target_location

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and player_at:
		print("interacted")
		$"../Player".position = Vector2(target_location)



func _on_bingus_door_body_entered(_body: Node2D) -> void:
	player_at = true
	$BingusDoor/InteractPrompt.show()
	target_location = Vector2(2597.5,-2962)
func _on_bingus_door_body_exited(_body: Node2D) -> void:
	player_at = false
	$BingusDoor/InteractPrompt.hide()


func _on_bingus_door_return_body_entered(_body: Node2D) -> void:
	player_at = true
	$BingusDoorReturn/InteractPrompt.show()
	target_location = Vector2(2252,163)

func _on_bingus_door_return_body_exited(_body: Node2D) -> void:
	player_at = false
	$BingusDoorReturn/InteractPrompt.hide()

func _on_speed_run_lava_body_entered(_body: Node2D) -> void:
	$"../Player".position = Vector2(-2729,322)


func _on_bingus_door_return_2_body_entered(body: Node2D) -> void:
	player_at = true
	$ButtonDoorReturn/InteractPrompt.show()
	target_location = Vector2(-1377,133)


func _on_bingus_door_return_2_body_exited(body: Node2D) -> void:
	player_at = true
	$ButtonDoorReturn/InteractPrompt.hide()
