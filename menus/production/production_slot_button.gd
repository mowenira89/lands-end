class_name ProductionSlotButton extends Button

var recipe:Recipe
var stuff:Stuff
var building:Building
var index:int

func create(i:int,r:Recipe=null,s:Stuff=null):
	index=i
	recipe=r
	stuff=s
	if stuff==RM.stuff["Meat"]:
		text="Hunt"
	elif stuff==RM.stuff["Wood"]:
		text="Gather"
	elif stuff==RM.stuff["Fish"]:
		text="Fish"
	
	
