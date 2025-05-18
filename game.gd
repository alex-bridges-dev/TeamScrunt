extends Node2D

func _ready():
	$Control/Graph2D.visible = false
	Dialogic.signal_event.connect(_signal)
	Dialogic.start("mainMenu")
	pass
	
func _process(delta):
	pass

func _signal(argument: String):
	match argument:
		"saveGame":
			Dialogic.Save.save()
		"loadGame":
			Dialogic.Save.load()
		"exitGame":
			get_tree().quit()
		"red":
			print("red")
		"orange":
			print("orange")
		"yellow":
			print("yellow")
		"green":
			print("green")
		"blue":
			print("blue")
		"purple":
			print("purple")
		"example":
			_example()
		"graph":
			_drawGraph()
		"clearGraph":
				$Control/Graph2D.visible = false
				$Control/Graph2D.remove_all()
		pass

func _example():
	print("Example")
	#Dialogic.VAR.playerName = "Bob"
	pass
func _drawGraph():
	var my_plot = $Control/Graph2D.add_plot_item("Choices", Color.WHITE, 1.0)
	for x in range(0, 11, 1):
		var y = randf_range(0.0, 1.0)
		my_plot.add_point(Vector2(x, y))
	$Control/Graph2D.grid_vertical_color = Color.WHITE
	$Control/Graph2D.grid_horizontal_color = Color.WHITE
	$Control/Graph2D.grid_horizontal_visible = true
	$Control/Graph2D.grid_vertical_visible = true
	$Control/Graph2D.visible = true

	pass
