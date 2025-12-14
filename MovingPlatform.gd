class_name MovingPlatform extends StaticBody3D


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	position += constant_linear_velocity * delta
