@tool
@icon ("res://Assets/Window.png")
extends NinePatchRect
class_name Window95

@export var Title: String = ""
@export var WaterColor: Color = Color.from_rgba8(255, 255, 255, 100)
@export var FishAvailible: Array = []
@export var Closable = true
@export var Draggable = false

@onready var TitleLabel: Label = Label.new()
@onready var CloseButton: Button = Button.new()

var HoldingTop = false

func _SetCloseButtonPosition(): 
	CloseButton.position = Vector2(size.x - 23, 5)
	CloseButton.visible = Closable

func _SetLabelProperties():
	TitleLabel.position = Vector2(5, 1)
	TitleLabel.size = Vector2(size.x - 10, 21)
	TitleLabel.text = Title

func _gui_input(Event: InputEvent) -> void:
	if !Draggable: return
	if Event is InputEventMouseButton && Event.button_index == MOUSE_BUTTON_LEFT:
		if Event.is_pressed():
			if Event.position.y <= 21:
				HoldingTop = true
				accept_event()
		else: HoldingTop = false
	elif Event is InputEventMouseMotion && HoldingTop:
		position += Event.relative
		accept_event()


func _ready() -> void:
	var CloseNormal = StyleBoxTexture.new()
	var ClosePressed = StyleBoxTexture.new()
	CloseNormal.texture = preload("res://Assets/CloseRegular.png")
	CloseNormal.set_texture_margin_all(4)
	ClosePressed.texture = preload("res://Assets/CloseRegular.png")
	ClosePressed.set_texture_margin_all(4)
	CloseButton.add_theme_stylebox_override("normal", CloseNormal)
	CloseButton.add_theme_stylebox_override("hover", CloseNormal)
	CloseButton.add_theme_stylebox_override("pressed", ClosePressed)
	CloseButton.size = Vector2(18, 14)
	CloseButton.name = "CloseButton"
	TitleLabel.add_theme_font_override("font", preload("res://Assets/Battlenet.ttf"))
	TitleLabel.add_theme_font_size_override("font_size", 24)
	TitleLabel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	TitleLabel.name = "Title"
	texture = preload("res://Assets/Window.png")
	patch_margin_left = 8
	patch_margin_top = 21
	patch_margin_right = 8
	patch_margin_bottom = 8
	_SetCloseButtonPosition()
	_SetLabelProperties()
	add_child(CloseButton)
	add_child(TitleLabel)

func _process(_Delta: float) -> void:
	_SetCloseButtonPosition()
	_SetLabelProperties()