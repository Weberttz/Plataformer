extends Node2D

const SPEED = 40.0
var direction = 1
@export var animated_sprite_2d: AnimatedSprite2D
@export var ray_cast_right: RayCast2D
@export var ray_cast_left: RayCast2D
var animacao: StringName = &"green"

func escolher_aleatoria() -> void:
	var lista: Array[StringName] = [&"green", &"purple"]
	animacao = lista.pick_random()

func _ready() -> void:
	escolher_aleatoria()
	animated_sprite_2d.play(animacao)
	
func _process(delta: float) -> void:
	if ray_cast_left.is_colliding():
		direction=1
	if ray_cast_right.is_colliding():
		direction-=1
	
	animated_sprite_2d.flip_h = direction < 0
		
	position.x += direction * SPEED * delta
