extends CanvasLayer
@onready var label: Label = $Control/Label

func _process(delta: float) -> void:
	if(Dialogic.VAR.interactions > 0 && Dialogic.VAR.interactions < 8):
		label.text = "Tips: $" + str(Dialogic.VAR.tipTotal)
	if(Dialogic.VAR.interactions >= 8):
		label.text = ""
	
