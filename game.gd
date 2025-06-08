extends Node2D

# An array of interactions. A 0 indicates that an interaction has not happened yet. 
var interactions = [0,0,0,0,0,0,0,0]
var choices = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
var nextChoice = 0
var numInteract = 0

func _ready():
	$Control/Graph2D.visible = false
	Dialogic.signal_event.connect(_signal)
	Dialogic.start("mainMenu")
	pass
	
func _input(event):
		if event.is_action_pressed("ui_cancel"):
			get_tree().quit()
	

# Signals a function call or set of operations based on a given string.
# This is connected to the "Signal" timeline entry within the Dialogic plug-in.
func _signal(argument: String):
	var colorVal = 3 # Default color value
	match argument:
		"saveGame":
			Dialogic.Save.save()
		"loadGame":
			Dialogic.Save.load()
		"exitGame":
			get_tree().quit()
		"red":
			colorVal = 1
			choices[nextChoice] = colorVal
			nextChoice += 1
			_updateDial(colorVal)
		"orange":
			colorVal = 2
			choices[nextChoice] = colorVal
			nextChoice += 1
			_updateDial(colorVal)
		"yellow":
			colorVal = 3
			choices[nextChoice] = colorVal
			nextChoice += 1
			_updateDial(colorVal)
		"green":
			colorVal = 4
			choices[nextChoice] = colorVal
			nextChoice += 1
			_updateDial(colorVal)
		"blue":
			colorVal = 5
			choices[nextChoice] = colorVal
			nextChoice += 1
			_updateDial(colorVal)
		"nextInteraction":
			_nextInteraction()
		"graph":
			_drawGraph()
		"clearGraph":
				$Control/Graph2D.visible = false
				$Control/Graph2D.remove_all()
		"resetInteractions":
			interactions = [0,0,0,0,0,0,0,0]
			nextChoice = 0
			numInteract = 0
		pass

# Updates the postition of the dial based on the most recent player input. 
func _updateDial(choice):
	if(choice < Dialogic.VAR.dial):
		Dialogic.VAR.dial -= 1
	if(choice > Dialogic.VAR.dial):
		Dialogic.VAR.dial += 1
	print("DEBUG - Current dial: ")
	print(Dialogic.VAR.dial)

# Leads the player to the next character interaction at random. 
# It will not visit the same interaction twice.
func _nextInteraction():
	if(Dialogic.VAR.firstInteract == false):
		Dialogic.VAR.firstInteract = true
		numInteract = 1
	if (numInteract >= 7):
		print("endGame")
		Dialogic.start_timeline("end_screen")
		
	# Randomized next scene logic.
	var random = randi_range(1,7)
	while (interactions[random - 1] != 0 && numInteract <= 7):
		random = randi_range(1,7)
		print("generating new random number...") 
		print(random)
	if (numInteract <= 7):
		print("random number:")
		print(random)
		match random:
			1:
				Dialogic.start_timeline("Scene_1")
				interactions[0] = 1
				numInteract += 1
			2:
				Dialogic.start_timeline("Scene_2")
				interactions[1] = 1
				numInteract += 1
			3:
				Dialogic.start_timeline("Scene_3")
				interactions[2] = 1
				numInteract += 1
			4:
				Dialogic.start_timeline("Scene_4")
				interactions[3] = 1
				numInteract += 1
			5:
				Dialogic.start_timeline("Scene_5")
				interactions[4] = 1
				numInteract += 1
			6:
				Dialogic.start_timeline("Scene_6")
				interactions[5] = 1
				numInteract += 1
			7:
				Dialogic.start_timeline("Scene_7")
				interactions[6] = 1
				numInteract += 1
	print("Interactions: ")
	print(numInteract)
	pass

# Draws a graph of the player's decisions throughout the story.
func _drawGraph():
	var my_plot = $Control/Graph2D.add_plot_item("Choices", Color.WHITE,1.0)
	var x = 0
	while(x < 16):
		var y = choices[x]
		print(str(x) + "," + str(y))
		my_plot.add_point(Vector2(x, y))
		x += 1
	$Control/Graph2D.grid_vertical_color = Color.WHITE
	$Control/Graph2D.grid_horizontal_color = Color.WHITE
	$Control/Graph2D.show_vertical_line = false
	$Control/Graph2D.show_horizontal_line = false
	$Control/Graph2D.visible = true
	pass
