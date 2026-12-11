extends KinematicBody2D

const SPEED = 100.0
const GRAVITY = 1800.0
const JUMP_SPEED = 650.0

var money = 0
var velocity = Vector2.ZERO

onready var money_label = $RichTextLabel

func _ready():
	money_label.text = "Money: 0"

func _physics_process(delta):
	var direction = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	velocity.x = direction * SPEED
	velocity.y += GRAVITY * delta
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = -JUMP_SPEED
	velocity = move_and_slide(velocity, Vector2.UP)

func make_money(to_add: int):
	money += to_add
	money_label.text = "Money: " + str(money)
