class_name MergingBody

extends Node

signal merge_found(merge_body: Node2D)

@export var merge_collision: Area2D
@export var group: String

func _ready() -> void:
	merge_collision.connect("body_entered", _on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body.get("group") == group and body != self:
		merge_found.emit(self)
