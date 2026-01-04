extends Node2D

@export var speed := 200
var direction := 0

@onready var anim := $AnimatedSprite2d

func move(dir):
	direction = dir
	anim.play("walk")
	anim.flip_h = dir > 0

func stop():
	direction = 0
	anim.play("idle")

func _process(delta):
	position.x += direction * speed * delta
