extends Node2D

@export var scenes: Array[RoomData] = []
const directionVectors = {
	"up": Vector2i.UP,
	"left": Vector2i.LEFT,
	"down": Vector2i.DOWN,
	"right": Vector2i.RIGHT,
}
var validRooms: Array[RoomData]
var rng = RandomNumberGenerator.new()
var lastRoom: Node2D
var lastRoomData: RoomData
var offsetX
var offsetY
var enteredFrom = ""
var currentGridPos: Vector2i = Vector2i.ZERO
var occupiedGrids: Array[Vector2i] = []
var validDirections: Array[String]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_map(10)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass

func generate_map(minimum: float) -> void:
	for i in range(minimum):
		validRooms.clear()
		validDirections.clear()
		offsetX = 0
		offsetY = 0
		if scenes.is_empty():
			return	
		if lastRoom:
			var directions = lastRoomData.get_available_directions(enteredFrom)
			if directions.is_empty(): return
			for direction in directions:
				var step = directionVectors[direction]
				var targetCell = currentGridPos + step
				if not occupiedGrids.has(targetCell):
					validDirections.append(direction)
			if validDirections.is_empty():
				return
			var chosenDirection = validDirections.pick_random()
			currentGridPos += directionVectors[chosenDirection]
			occupiedGrids.append(currentGridPos)
			if chosenDirection == "up": 
				offsetY = -1
				enteredFrom = "down"
			if chosenDirection == "left": 
				offsetX = -1
				enteredFrom = "right"
			if chosenDirection == "down": 
				offsetY = 1
				enteredFrom = "up"
			if chosenDirection == "right": 
				offsetX = 1
				enteredFrom = "left"
			for scene in scenes:
				if scene.up and enteredFrom == "up":
					validRooms.append(scene)
				if scene.left and enteredFrom == "left":
					validRooms.append(scene)
				if scene.down and enteredFrom == "down":
					validRooms.append(scene)
				if scene.right and enteredFrom == "right":
					validRooms.append(scene)
			if validRooms.is_empty(): return
		else: 
			validRooms = scenes.duplicate()
			offsetX = 0
			offsetY = 0
		var chosenData = validRooms.pick_random()
		var newRoom = chosenData.scene.instantiate() as Node2D
		add_child(newRoom)
		if lastRoom:
			newRoom.global_position.x = lastRoom.global_position.x + (1482 * offsetX)
			newRoom.global_position.y = lastRoom.global_position.y + (972 * offsetY)
		lastRoom = newRoom
		lastRoomData = chosenData
