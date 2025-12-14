class_name Actor3DController extends Node


@onready var actor: Actor3D = $".."
@onready var synchronizer: MultiplayerSynchronizer = $synchronizer


func _ready() -> void:
	synchronizer.synchronized.connect(_on_sync)
	synchronizer.delta_synchronized.connect(_on_delta_sync)
	synchronizer.visibility_changed.connect(_on_visibility_changed)

func _physics_process(_delta: float) -> void:
	if not is_multiplayer_authority():
		return

func _on_sync() -> void:
	pass

func _on_delta_sync() -> void:
	pass

func _on_visibility_changed(peer_id: int) -> void:
	pass
