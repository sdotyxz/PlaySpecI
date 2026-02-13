extends Node2D

@onready var player: Node2D = $Player

func _ready() -> void:
	print("🎮 PlaySpecI initialized!")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = !get_tree().paused
