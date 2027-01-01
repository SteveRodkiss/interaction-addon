extends Node3D

@onready var animation_player : AnimationPlayer = $AnimationPlayer

var is_open : bool = false


func open() -> void:
	animation_player.play("Open")
	is_open = true

func close() -> void:
	animation_player.play("Close")
	is_open = false

func reset() -> void:
	animation_player.play("RESET")
	is_open = false

func toggle() -> void:
	if animation_player.is_playing():
		animation_player.stop()
	if is_open:
		close()
	else:
		open()
