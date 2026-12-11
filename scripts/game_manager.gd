extends Node2D

var score = 0
@onready var label: Label = $"../CanvasLayer/Control/ScoreLabel"

func add_score(point):
	score += point
	label.text = "Pontos: " + str(score)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = "Pontos: " + str(score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
