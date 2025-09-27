extends Node
var score = 0
@onready var label: Label = $Label
func add_point():
	score+= 1
	label.text= "You made it! colect " +"\n"+str(score) + " coins of 13"
