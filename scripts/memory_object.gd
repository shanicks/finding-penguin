extends Area2D
@export var animation_name: String = "coin"
@export var full_text: String = "This is the default text"
@export var item: Sprite2D
@export var audio: AudioStream
@onready var timer = $Timer
@onready var timer2 = $Timer2

@onready var label = $Label
@onready var animationPlayer = $AnimationPlayer
@onready var audio_player = $AudioStreamPlayer2D2
@onready var coin = $coin

var current_index: int = 0
var typing_speed := 0.04  # seconds per character
var is_typing := false
const display_time = 5

func _ready() -> void:
	if item:
		item.hide()
	label.hide()
	label.text = ""
	timer.wait_time = typing_speed
	timer2.wait_time = display_time
	timer.one_shot = false
	timer2.one_shot = false
	if coin.sprite_frames and coin.sprite_frames.has_animation(animation_name):
		coin.play(animation_name)
var revealed = false
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("body entered")
		animationPlayer.play("pickup")
		if audio:
			audio_player.stream = audio
			audio_player.play()
		if not revealed:
			revealed = true
			coin.hide()
			if item:
				item.show()
			GameState.memory_objects_count+=1
			print("collected: ", GameState.memory_objects_count)
		
		if not is_typing:
			print("START TYPING")
			label.show()
			label.add_theme_color_override("font_shadow_color", "#555555")
			label.add_theme_color_override("font_outline_color", "#000000")
			#label.theme_type_variation = "TooltipLabel"
			current_index = 0
			label.text = ""
			is_typing = true
			timer.start()


func _on_timer_timeout() -> void:
	#print("TIMER TICK")
	if is_typing:
		current_index += 1
		label.text = full_text.substr(0, current_index)

		if current_index >= full_text.length():
			is_typing = false
			timer.stop() # Replace with function body.
			#timer2.start()

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		timer2.start() # Replace with function body.
		audio_player.stop()

func _on_timer_2_timeout() -> void:
	label.hide()
	label.text = ""
	timer2.stop() # Replace with function body.
