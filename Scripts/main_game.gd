#Declarations
extends Node2D
@export var O_Marker : PackedScene
@export var X_Marker : PackedScene

#Variables
#p.s I won't define most variables since they're pretty defined
var player     : int
var count      : int
var board_size : Vector2 
var grid_size  : int
var grid_pos   : Vector2i
var grid_data  : Array

#Input Function
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if event.position < board_size:
				if $Board.get_rect().has_point($Board.get_local_mouse_position()):
					grid_pos = Vector2i(event.position / grid_size)
					#P.S Idk in what world I was tryna debug this error even though
					#It was my mistake and I was re-assigning the same variable 
					#with diff values LMAOOOOO T~T
					if grid_data[grid_pos.y][grid_pos.x] == 0:
						grid_data[grid_pos.y][grid_pos.x] = player
						#I Honestly dk how ts works, claude gave me T-T
						#pretty sure this much assistance works though.
						create_marker(player, $Board.to_global(Vector2(grid_pos - Vector2i.ONE) * grid_size))
						player *= -1
						print(grid_data)

#on Game start func 
func _ready() -> void:
	
	board_size = $Board.texture.get_size()
	#Gets the board size..
	grid_size = int(board_size.x / 3) #Gets the board size
	#P.S Idk how it worked but it worked LMAOOO XD (didn't expect it to)
	new_game() #temp func name

func _process(delta: float) -> void:
	pass

func new_game():
	#basically the numerical 3x3 grid of the table.
	grid_data = [
		[0, 0, 0],
		[0, 0, 0],
		[0, 0, 0]
	] 
	
	#Player value
	player = 1
	

func create_marker(player, position):
	#places the marker at the player's place. (idk how will I do but def will)
	if player == 1:
		var X = X_Marker.instantiate()
		X.global_position = position
		add_child(X)
	else:
		var O = O_Marker.instantiate()
		O.global_position = position
		add_child(O)
		
