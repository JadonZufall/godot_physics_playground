class_name AutoSpawner extends Node3D

@export var delay: int = 1
@export var is_spawning: bool = true
@export var target: PackedScene
@export var spawn_limit: int = -1
var spawn_count: int = 0

var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	add_child(timer)
	timer.one_shot = false
	timer.timeout.connect(_spawn)
	timer.start(delay)

func _spawn() -> void:
	if not is_spawning:
		return
	if spawn_limit >= 0 and spawn_count >= spawn_limit:
		return
	var child: Node = target.instantiate()
	child.name = "child#%d" % spawn_count
	add_child(child)
	spawn_count += 1
