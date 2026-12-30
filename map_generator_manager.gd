class_name MapGeneratorManager
extends Node2D

signal mapGenerated(occupiedGrids: Dictionary)
@export var Hscenes: Array[RoomData] = []
@export var scenes: Array[RoomData] = []
@export var deadEndScenes: Array[RoomData] = []
const directionVectors = {
	"up": Vector2i.UP,
	"left": Vector2i.LEFT,
	"down": Vector2i.DOWN,
	"right": Vector2i.RIGHT,
}
var validRooms: Array[RoomData]
var rng = RandomNumberGenerator.new()
var requiredRng = 4
var lastRoom: Node2D
var lastRoomData: RoomData
var offsetX
var offsetY
var enteredFrom = ""
var currentGridPos: Vector2i = Vector2i.ZERO
var occupiedGrids: Dictionary = {}
var validDirections: Array[String]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_map(3)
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
		if Hscenes.is_empty() or scenes.is_empty():
			return
		if lastRoom:
			var directions = lastRoomData.get_available_directions(enteredFrom)
			if directions.is_empty(): break
			for direction in directions:
				var step = directionVectors[direction]
				var targetCell = currentGridPos + step
				if not occupiedGrids.has(targetCell):
					validDirections.append(direction)
			if validDirections.is_empty():
				break
			var chosenDirection = validDirections.pick_random()
			if validDirections.has("left"):
				chosenDirection = "left"
			elif validDirections.has("right"):
				chosenDirection = "right"
			currentGridPos += directionVectors[chosenDirection]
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
			if rng.randi_range(1,10) > 6:
				for scene in scenes:
					if scene.up and enteredFrom == "up":
						validRooms.append(scene)
					if scene.left and enteredFrom == "left":
						validRooms.append(scene)
					if scene.down and enteredFrom == "down":
						validRooms.append(scene)
					if scene.right and enteredFrom == "right":
						validRooms.append(scene)
			else:
				for scene in Hscenes:
					if scene.up and enteredFrom == "up":
						validRooms.append(scene)
					if scene.left and enteredFrom == "left":
						validRooms.append(scene)
					if scene.down and enteredFrom == "down":
						validRooms.append(scene)
					if scene.right and enteredFrom == "right":
						validRooms.append(scene)
			if validRooms.is_empty(): break
		else: 
			validRooms.append(deadEndScenes[0])
			offsetX = 0
			offsetY = 0
		var chosenData = validRooms.pick_random()
		occupiedGrids[currentGridPos] = chosenData
		if not chosenData.scene:
			print("why is you buggin")
			return
		var newRoom = chosenData.scene.instantiate() as Node2D
		add_child(newRoom)
		if lastRoom:
			newRoom.global_position.x = lastRoom.global_position.x + (1482 * offsetX)
			newRoom.global_position.y = lastRoom.global_position.y + (972 * offsetY)
		lastRoom = newRoom
		lastRoomData = chosenData
	while rng.randi_range(1,5) <= requiredRng:
		validRooms.clear()
		validDirections.clear()
		offsetX = 0
		offsetY = 0
		if Hscenes.is_empty() or scenes.is_empty():
			return
		if lastRoom:
			var directions = lastRoomData.get_available_directions(enteredFrom)
			if directions.is_empty(): break
			for direction in directions:
				var step = directionVectors[direction]
				var targetCell = currentGridPos + step
				if not occupiedGrids.has(targetCell):
					validDirections.append(direction)
			if validDirections.is_empty():
				break
			var chosenDirection = validDirections.pick_random()
			if validDirections.has("left"):
				chosenDirection = "left"
			elif validDirections.has("right"):
				chosenDirection = "right"
			currentGridPos += directionVectors[chosenDirection]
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
			if rng.randi_range(1,10) > 6:
				for scene in scenes:
					if scene.up and enteredFrom == "up":
						validRooms.append(scene)
					if scene.left and enteredFrom == "left":
						validRooms.append(scene)
					if scene.down and enteredFrom == "down":
						validRooms.append(scene)
					if scene.right and enteredFrom == "right":
						validRooms.append(scene)
			else:
				for scene in Hscenes:
					if scene.up and enteredFrom == "up":
						validRooms.append(scene)
					if scene.left and enteredFrom == "left":
						validRooms.append(scene)
					if scene.down and enteredFrom == "down":
						validRooms.append(scene)
					if scene.right and enteredFrom == "right":
						validRooms.append(scene)
			if validRooms.is_empty(): break
		else: 
			validRooms.append(deadEndScenes[0])
			offsetX = 0
			offsetY = 0
		var chosenData = validRooms.pick_random()
		occupiedGrids[currentGridPos] = chosenData
		if not chosenData.scene:
			print("why is you buggin")
			return
		var newRoom = chosenData.scene.instantiate() as Node2D
		add_child(newRoom)
		if lastRoom:
			newRoom.global_position.x = lastRoom.global_position.x + (1482 * offsetX)
			newRoom.global_position.y = lastRoom.global_position.y + (972 * offsetY)
		lastRoom = newRoom
		lastRoomData = chosenData
		print("survived one check")
		requiredRng -= 1
	for gridPos in occupiedGrids.keys().duplicate():
		var roomData = occupiedGrids[gridPos]
		for direction in roomData.get_available_directions(""):
			var targetGrid = gridPos + directionVectors[direction]
			if not occupiedGrids.has(targetGrid):
				var neededEnterance: String
				if direction == "up":
					neededEnterance = "down"
				if direction == "left":
					neededEnterance = "right"
				if direction == "down":
					neededEnterance = "up"
				if direction == "right":
					neededEnterance = "left"	
				for deadEnd in deadEndScenes:
					if deadEnd.get(neededEnterance):
						var newDeadEnd: Node2D = deadEnd.scene.instantiate()
						add_child(newDeadEnd)
						newDeadEnd.global_position.x = (targetGrid.x * 1482)
						newDeadEnd.global_position.y = (targetGrid.y * 972)
						occupiedGrids[targetGrid] = deadEnd
						break
	mapGenerated.emit(occupiedGrids)
