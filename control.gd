extends Control
@onready var label: Label = $Label

func _process(delta: float) -> void:
	if(Dialogic.VAR.mainMenu == false && Dialogic.VAR.interactions < 8):
		label.add_theme_font_size_override("font_size",36)
		label.text = "TIPS: $" + str(Dialogic.VAR.tipTotal)
		#print(label.text)
	if(Dialogic.VAR.interactions >= 8):
		label.text = ""
	if(Dialogic.VAR.mainMenu):
		label.visible = false
	if(Dialogic.VAR.mainMenu == false):
		label.visible = true
		
	
