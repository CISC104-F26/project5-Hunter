extends Node

var player_at = false
var target_location

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and player_at:
		print("interacted")
		$"../Player".position = Vector2(target_location)



func _on_bingus_door_body_entered(body: Node2D) -> void:
	player_at = true
	$BingusDoor/InteractPrompt.show()
	target_location = Vector2(2554,-1641)
func _on_bingus_door_body_exited(body: Node2D) -> void:
	player_at = false
	$BingusDoor/InteractPrompt.hide()
