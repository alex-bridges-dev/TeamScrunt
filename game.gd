extends Node2D

func _ready():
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
		"blue":
			print("blue")
		"example":
			_example()
	pass

func _example():
	print("Example")
	#Dialogic.VAR.playerName = "Bob"
	pass
