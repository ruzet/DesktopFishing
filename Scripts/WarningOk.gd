extends Button

func _ready() -> void:
	pressed.connect(func():
		$"..".position = Vector2(-270, 270)
)
