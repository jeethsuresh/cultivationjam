extends Area2D

var player = null

onready var prompt = $RichTextLabel

func _physics_process(_delta):
	if is_instance_valid(player) and Input.is_action_just_pressed("extract_money"):
		player.make_money(1)

func _on_Area2D_body_entered(body):
	if body.has_method("make_money"):
		player = body
		prompt.show()

func _on_Area2D_body_exited(body):
	if body == player:
		player = null
		prompt.hide()
