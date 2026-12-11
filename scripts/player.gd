extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -260.0
const MAX_JUMPS = 2
var is_dead = false
var jumps_left = 2
@onready var player_jump: AudioStreamPlayer2D = $PlayerJump
@onready var player_hurts: AudioStreamPlayer2D = $PlayerHurts
@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if is_dead: return
	# Adiciona gravidade
	if not is_on_floor():
		velocity += get_gravity() * delta
		sprite.play("rolling")
	else:
		jumps_left = MAX_JUMPS
		
	# Pulo
	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		player_jump.play()
		velocity.y = JUMP_VELOCITY
		jumps_left-=1

	# Pega o input da direcao e o movimento 
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED	
		sprite.play("running")
		# Inverte sprite com base na direcao
		sprite.flip_h = direction < 0
	else:
		velocity.x = 0
		if is_on_floor():
			sprite.play("idle")

	move_and_slide()
	
func die():
	if is_dead: return
	is_dead = true
	player_hurts.play()
	sprite.play("hit")
	await sprite.animation_finished
	
	sprite.play("death")
	
	var timer = get_tree().create_timer(2.0)
	await timer.timeout
	
	# renascimento
	get_tree().reload_current_scene()
