extends Node

var _scene_container:Node:
	get():
		return get_tree().get_first_node_in_group(&"scene_container")


func set_scene(node:Node) -> void:
	var scene_container = _scene_container
	for child in scene_container.get_children():
		child.queue_free()
	await get_tree().process_frame
	scene_container.add_child(node)
