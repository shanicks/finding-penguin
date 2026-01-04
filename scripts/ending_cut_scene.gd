extends Node2D
@onready var ap = $AnimationPlayer
@onready var player = $Player
@onready var guy = $Guy
@onready var rect = $ColorRect
@onready var timer = $Timer
@onready var enemy = $enemy
@onready var cake = $StrawberryCake
@onready var iss = $iss
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#ap.play("camera")
	 # Replace with function body.
	print("ending cut scene script")
	ap.play("fade_out")
	player.frozen = true
	iss.hide()
	#ap.play("bomb projectile")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var player_vx = player.velocity.x

	if abs(player_vx) < 1:
		guy.stop()
	else:
		guy.move(-sign(player_vx))

func _on_timer_timeout() -> void:
	
	ap.play("bomb projectile") # Replace with function body.


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_out":
		timer.start()
	if anim_name == "bomb projectile":
		timer.stop()
		enemy.hide()
		guy.show()
		player.frozen = false # Replace with function body.


func _on_zone_body_entered(body: Node2D) -> void:
 	# Replace with function body.
	if body.name == "Player":
		cake.hide()
		player.hide()
		enemy.hide()
		guy.hide()
		iss.show()
		iss.play()
		#print(body.name)
		ap.play("text1")
		ap.play("text")
