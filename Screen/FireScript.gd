extends Node2D

signal PlayerHit(player)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.



func OnFireBodyEntered(body):
	emit_signal("PlayerHit", body)
	if body.has_method("TakeDamage"):
		body.TakeDamage(20)
