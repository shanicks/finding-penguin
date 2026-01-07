extends Node


# Called when the node enters the scene tree for the first time.
var memory_objects_count = 0
var total_memory_objects = 9
var scene_changed = false
@onready var anim = $"../anim"
func _ready() -> void:
	#anim.play("job")
	pass
func _process(delta: float) -> void:
	#print("sm i visible")
	if (memory_objects_count == total_memory_objects and not scene_changed) :
	#if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://scenes/ending_cut_scene.tscn")
		scene_changed = true
