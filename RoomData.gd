class_name RoomData
extends Resource

@export var scene: PackedScene

@export_group("Valid Next Directions")
@export var up: bool = false
@export var left: bool = false
@export var down: bool = false
@export var right: bool = false



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func get_available_directions(blocked: String = "") -> Array[String]:
	var directions: Array[String] = []
	if up and blocked != "up": directions.append("up")
	if left and blocked != "left": directions.append("left")
	if down and blocked != "down": directions.append("down")
	if right and blocked != "right": directions.append("right")
	return directions
