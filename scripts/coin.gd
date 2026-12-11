extends Area2D
@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound

# Chamada quando um no entra em uma arvore de cena pela primeira vez
func _ready() -> void:
	pass # Replace with function body.

# Chamada a cada frame
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	hide()
	%GameManager.add_score(5)
	pickup_sound.play()
	await pickup_sound.finished
	queue_free()
