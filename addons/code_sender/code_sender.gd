extends Control

@onready var btn = $VBoxContainer/Button
@onready var label = $VBoxContainer/Label

func _ready():
	print("✅ UI READY")
	btn.pressed.connect(on_button_pressed)

func on_button_pressed():
	print("🔥 BUTTON CLICKED")
	label.text = "Button Works!"
