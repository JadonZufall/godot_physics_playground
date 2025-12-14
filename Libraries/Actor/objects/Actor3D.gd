class_name Actor3D extends CharacterBody3D

@onready var controller: Actor3DController = $controller
@onready var agent: NavigationAgent3D = $agent
@onready var collider: CollisionShape3D = $collider
@onready var model: Node3D = $model
@onready var mesh: MeshInstance3D = $model/mesh


func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	
	move_and_slide()
