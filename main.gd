extends Node
@onready var score_label: Label = $HUD/ScorePanel/ScoreLabel

var level: int = 1
var score: int = 0
var current_level_root: Node = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level_root = get_node("LevelRoot")
	_load_level(level)
	pass

func _load_level(level_number: int) -> void:
	if current_level_root:
		current_level_root.queue_free()
		
		var level_path = "res://scenes/levels/level%s.tscn" % level_number
		current_level_root = load(level_path).instantiate()
		add_child(current_level_root)
		current_level_root.name = "LevelRoot"
		
func _setup_level() -> void:
	var exit = $LevelRoot.get_node_or_null("Exit")	
	if exit:
		exit.body_entered.connect(on_exit_body_entered)
	
	var apples = $LevelRoot.get_node_or_null("Apples")
	if apples:
		for enemy in apples.get_children():
			enemy.collected.connect(increase_score)

	var enemies = $LevelRoot.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)

func increase_score() -> void:
	score += 1
	score_label.text = "Crab Apples: %s" % score

func on_exit_body_entered(body : Node2D) -> void:
	if body.name == "Player":
		level += 1
		print(level)
	else:
		print("nah")

func _on_player_died(body):
	pass


func _on_exit_body_entered(body: Node2D) -> void:
	print("Something entered the flag!")
	print(body.name)

	if body.name == "Player":
		level += 1
		print(level)
		call_deferred("_load_level" , level)
