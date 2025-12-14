class_name SceneLoader extends Node

signal scene_loaded(scene: Node)
signal scene_unloaded(scene: Node)

enum SceneType { AUTO, SCENE_3D, SCENE_2D, SCENE_UI }

func _ready() -> void:
	pass

func load_scene(scene: PackedScene, scene_type: SceneType=SceneType.AUTO, edit_state: PackedScene.GenEditState=0) -> void:
	var child: Node = scene.instantiate(edit_state)
	child.name = scene.resource_name
	add_child(child)

func unload_scene(scene: PackedScene, scene_type: SceneType=SceneType.AUTO, edit_state: PackedScene.GenEditState=0) -> void:
	pass
	
