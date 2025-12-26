@tool
extends EditorPlugin

var dock

func _enter_tree():
	var scene = preload("res://addons/code_sender/code_sender.tscn")
	dock = scene.instantiate()

	# Add to RIGHT panel
	add_control_to_dock(DOCK_SLOT_RIGHT_UL, dock)

	print("✅ Code Sender Loaded")


func _exit_tree():
	if dock:
		remove_control_from_docks(dock)
		dock.queue_free()
