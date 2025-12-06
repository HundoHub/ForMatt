extends CharacterBody2D


#region Player Variables

# Nodes
@onready var spriteAnim = $AnimatedSprite2D
@onready var collider = $CollisionShape2D
@onready var States = $StateMachine
@onready var camera = $Camera


# Physics Variables
const RunSpeed: float  = 250.0
const Acceleration: float = 200.0
const Deceleration = 60
const Gravity: float = 1500
const JumpVelocity: float = -375
const MaxJumps: int = 2


@export var moveSpeed = RunSpeed
@export var moveDirectionX = 0
@export var jumps = 0
@export var facing = 1

@export var MaxHealth := 100
var currentHealth := MaxHealth

# Input Variables
var keyUp = false
var keyDown = false
var keyLeft = false
var keyRight = false
var keyJump = false
var keyJumpPressed = false
var keySlash = false
var keySlashPressed = false

# State Machine
var currentState = null
var previousState = null

#endregion

#region Main Loop Functions

func _ready():
	# Initialize State Machine
	for state in States.get_children():
		state.States = States
		state.Player = self
	previousState = States.Fall
	currentState = States.Fall

func _draw():
	currentState.Draw()

func _physics_process(delta):
	
	# Get Input States
	GetInputStates()
	
	HandleSlash()
	
	currentState.Update(delta)
	
	# Handle Gravity
	#HandleGravity(delta)
	
	# Handle Movement
	HorizontalMovement()
	HandleJump()
	

	
	# Commit Movement
	move_and_slide()
	

func ChangeState(nextState):
	if (nextState == currentState):
		return
	if nextState != null:
		previousState = currentState
		previousState.ExitState()
		currentState = nextState
		currentState.EnterState()
		print("State Chnge From: " + previousState.Name + " to: " + currentState.Name)
#endregion

#region Custom Functions

func GetInputStates():
	
	
	keyUp = Input.is_action_pressed("up")
	keyDown = Input.is_action_pressed("down")
	keyLeft = Input.is_action_pressed("left")
	keyRight = Input.is_action_pressed("right")
	keyJump = Input.is_action_pressed("jump")
	keyJumpPressed = Input.is_action_just_pressed("jump")
	keySlash = Input.is_action_pressed("slash")
	keySlashPressed = Input.is_action_just_pressed("slash")
	
	
	if (keyRight): facing = 1
	if (keyLeft): facing = -1

func HandleSlash():
	if keySlashPressed:
		ChangeState(States.Slash)

func HorizontalMovement(acceleration: float = Acceleration, deceleration: float = Deceleration):
	
	moveDirectionX = Input.get_axis("left","right")
	if (moveDirectionX != 0):
		velocity.x = move_toward(velocity.x, moveDirectionX * moveSpeed, acceleration)
	else: 
		velocity.x = move_toward(velocity.x, moveDirectionX * moveSpeed, deceleration)

func HandleFalling():
	if (!is_on_floor()):
		ChangeState(States.Fall)

func HandleLanding():
	if(is_on_floor()):
		jumps = 0
		ChangeState(States.Idle)

func HandleGravity(delta, gravity: float = Gravity):
	if (!is_on_floor()):
		velocity.y += gravity * delta

func HandleJump():
	if ((keyJumpPressed) and (jumps < MaxJumps) and (is_on_floor())):
		velocity.y = JumpVelocity
		jumps += 1
		ChangeState(States.Jump)

func HandleFlipH():
	spriteAnim.flip_h = (facing < 1)

func TakeDamage(amount: int):
	currentHealth -= amount
	print("Player HP: ", currentHealth)
	if currentHealth<= 0:
		DeathState()
		
func DeathState():
	queue_free()
#endregion
