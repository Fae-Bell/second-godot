extends Node2D

var holding_obj: Node2D = null
const impulse_power := 200.0
const impulse_range := 100.0
var obj = load("res://scenes/chick_egg.tscn")

func _process(_delta: float) -> void:
	if holding_obj == null:
		create_new_obj()
	
	if Input.is_action_just_pressed("mouse_click"):
		drop_obj()
	
	if holding_obj != null:
		holding_obj.global_position = get_global_mouse_position()

func _on_merge_found(merge_body: Node2D) -> void:
	for node: Node in get_children(true):
		var explosion_position: Vector2 = merge_body.global_position
		var direction: Vector2 = node.global_position - explosion_position
		var distance: float = direction.length()
		if distance < impulse_range:
			node.apply_impulse(direction.normalized() * impulse_power)

func create_new_obj():
	holding_obj = obj.instantiate()
	holding_obj.get_node("MergeArea/MergeCollision").disabled = true
	holding_obj.get_node("BounceCollision").disabled = true
	holding_obj.global_position = get_global_mouse_position()
	holding_obj.gravity_scale = 0
	add_child(holding_obj)

func drop_obj():
	holding_obj.connect("merge_found", _on_merge_found)
	holding_obj.get_node("MergeArea/MergeCollision").disabled = false
	holding_obj.get_node("BounceCollision").disabled = false
	holding_obj.gravity_scale = 1
	holding_obj = null
