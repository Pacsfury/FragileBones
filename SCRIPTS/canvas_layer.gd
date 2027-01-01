extends CanvasLayer

@export var TEST_TOUCH: bool = false

func _ready() -> void:
	visible = DisplayServer.is_touchscreen_available() or OS.has_feature("mobile") or TEST_TOUCH


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _trigger_action(action_name: StringName) -> void:
	Input.action_press(action_name)
	await get_tree().physics_frame
	Input.action_release(action_name)


func _on_attack_pressed() -> void:
	_trigger_action("x")


func _on_dash_pressed() -> void:
	_trigger_action("dash")
