extends Node2D

@export var value := 1

@onready var CoinSound = $CoinAudioPlayer

signal Collected(value)


func _ready():
	pass



func _process(_delta):
	pass


func OnCoinBodyEntered(body):
	if body.is_in_group("player"):
		emit_signal("Collected")
		CoinSound.play()
		queue_free()
