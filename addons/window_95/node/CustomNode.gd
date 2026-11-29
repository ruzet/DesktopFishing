@tool
@icon ("res://Assets/Window.png")
extends NinePatchRect
class_name Window95

@export var Title: String = ""
@export var WaterColor: Color = Color.from_rgba8(255, 255, 255, 100)
@export var FishAvailible: Array = []
@export var Fishable = false
@export var Closable = true
@export var Draggable = false
@export var CurrentFishingWindow = false

@onready var TitleLabel: Label = Label.new()
@onready var CloseButton: Button = Button.new()
@onready var FishButton: Button = Button.new()

var HoldingTop = false

func _SetButtonPositions(): 
	CloseButton.position = Vector2(size.x - 23, 5)
	CloseButton.visible = Closable
	FishButton.position = Vector2(size.x - 46, 5)
	FishButton.visible = false if !Fishable else !CurrentFishingWindow

func _SetLabelProperties():
	TitleLabel.position = Vector2(5, 1)
	TitleLabel.size = Vector2(size.x - 10, 21)
	TitleLabel.text = Title

func _SetFishingWindowProperties():
	size = Vector2(450, 300)
	global_position = Vector2(246, 180)

func _CloseWindow(): queue_free()
func _SetFishingWindow():
	var CurrentSize = size
	var CurrentPosition = global_position
	var LastFishingWindow = null
	for LoadedWindow: Window95 in get_tree().get_nodes_in_group("Window95Windows"):
		if LoadedWindow.CurrentFishingWindow:
			LoadedWindow.CurrentFishingWindow = false
			LoadedWindow.size = CurrentSize
			LoadedWindow.global_position = CurrentPosition
			break
	CurrentFishingWindow = true
	_SetFishingWindowProperties()

func _SetButtonProperties(ButtonObject: Button, ButtonName: String, ClickCallback: Callable):
	var NormalStyle = StyleBoxTexture.new()
	var PressedStyle = StyleBoxTexture.new()
	NormalStyle.texture = load("res://Assets/" + ButtonName + "Regular.png")
	NormalStyle.set_texture_margin_all(4)
	PressedStyle.texture = load("res://Assets/" + ButtonName + "Pressed.png")
	PressedStyle.set_texture_margin_all(4)
	ButtonObject.add_theme_stylebox_override("normal", NormalStyle)
	ButtonObject.add_theme_stylebox_override("hover", NormalStyle)
	ButtonObject.add_theme_stylebox_override("pressed", PressedStyle)
	ButtonObject.size = Vector2(18, 14)
	ButtonObject.pressed.connect(ClickCallback)
	ButtonObject.name = ButtonName
	return ButtonObject

func _gui_input(Event: InputEvent) -> void:
	if !Draggable: return
	if Event is InputEventMouseButton && Event.button_index == MOUSE_BUTTON_LEFT:
		if Event.is_pressed():
			if Event.position.y <= 21:
				HoldingTop = true
				accept_event()
		else: HoldingTop = false

func _input(Event: InputEvent) -> void:
	if !Draggable || !HoldingTop: return
	if Event is InputEventMouseMotion && HoldingTop:
		position += Event.relative
		accept_event()
	elif Event is InputEventMouseButton && Event.button_index == MOUSE_BUTTON_LEFT && !Event.is_pressed():
		HoldingTop = false
		accept_event()

func _ready() -> void:
	if find_child("Title"): find_child("Title").queue_free()
	if find_child("Close"): find_child("Close").queue_free()
	if find_child("FishButton"): find_child("FishButton").queue_free()
	_SetButtonProperties(CloseButton, "Close", _CloseWindow)
	_SetButtonProperties(FishButton, "FishButton", _SetFishingWindow)
	TitleLabel.add_theme_font_override("font", preload("res://Assets/Battlenet.ttf"))
	TitleLabel.add_theme_font_size_override("font_size", 24)
	TitleLabel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	TitleLabel.name = "Title"
	texture = preload("res://Assets/Window.png")
	patch_margin_left = 8
	patch_margin_top = 21
	patch_margin_right = 8
	patch_margin_bottom = 8
	_SetButtonPositions()
	_SetLabelProperties()
	add_child(CloseButton)
	add_child(FishButton)
	add_child(TitleLabel)
	add_to_group("Window95Windows")

func _process(_Delta: float) -> void:
	if CurrentFishingWindow: _SetFishingWindowProperties()
	_SetButtonPositions()
	_SetLabelProperties()