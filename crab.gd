extends CharacterBody2D

const SPEED = 100.0
var direction = -1.0

func add_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

# Called when the node enters the scene tree for the first time.
func move_enemy():
	velocity.x = SPEED * direction

func platform_edge():
	if not $RayCast2D.is_colliding():
		direction = -direction
		$RayCast2D.position.x *= -1

func reverse_direction():
	if is_on_wall():
		direction = -direction

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	add_gravity(delta)
	move_enemy()
	move_and_slide()
	reverse_direction()
	platform_edge()
