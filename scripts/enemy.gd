extends Node2D

@onready var masked = $enemy
@onready var penguin = $pingu
@onready var ap = $enemy/AudioStreamPlayer2D
@onready var anim = $AnimationPlayer
var abducted = false
var level_object_total = 3
#func _ready() -> void:
func _process(delta: float) -> void:
	#anim.play("job")
	#print("count" + str())
	if abducted: return
	if level_object_total <= GameState.total_memory_objects and  GameState.memory_objects_count == level_object_total:
		#abducted = true
		if masked and penguin:
			level_object_total+=3
			start_abduction()
	
func start_abduction():
	ap.play()
	masked.visible = true
	masked.play("walk")

	# 1️⃣ Move masked man to penguin
	var tween = create_tween()
	masked.flip_h = true
	tween.tween_property(masked, "position:x", penguin.position.x - 30, 1.0)
	await tween.finished

	# 2️⃣ Drag both right
	var tween2 = create_tween()
	masked.flip_h = false
	tween2.set_parallel()
	tween2.tween_property(masked, "position:x", masked.position.x + 600, 1.5)
	tween2.tween_property(penguin, "position:x", penguin.position.x + 600, 1.5)
	await tween2.finished

	# 3️⃣ Hide masked man and penguin
	masked.visible = false
	masked.stop()
	penguin.visible = true
	
	ap.stop()
	print("Penguin stolen!", level_object_total)
