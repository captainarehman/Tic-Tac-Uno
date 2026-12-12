#Declarations
extends Node2D

#Variables
var board_size : Vector2
var grid_size  : int
var grid_pos   : Vector2i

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
					print(grid_pos)


#on Game start func 
func _ready() -> void:
	
	board_size = $Board.texture.get_size()
	#Gets the board size..
	new_game()

func _process(delta: float) -> void:
	pass

func new_game():
	grid_size = int(board_size.x / 3) #Gets the board size
	#P.S Idk how it worked but it worked LMAOOO XD (didn't expect it to) 
