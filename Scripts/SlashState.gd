extends PlayerState

var slashTime := 0.15
var timer := 0.0

func EnterState():
	Name = "Slash"
	timer = slashTime
	

func ExitState():
	pass

func Draw():
	pass
	
func Update(delta: float):
		#Handle Movements
	Player.HorizontalMovement()
	Player.HandleJump()
	Player.HandleFalling()
	HandleAnimations()
	
	timer -= delta
	if timer <= 0:
		if Player.is_on_floor():
			Player.ChangeState(Player.States.Idle)
		else:
			Player.ChangeState(Player.States.Fall)
	
func HandleAnimations():
	Player.spriteAnim.play("slash")
	Player.HandleFlipH()
