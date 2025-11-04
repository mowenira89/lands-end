class_name ModifyJobsBuff extends Buff

@export var CLASS:Population.CLASS
@export var num:int
@export var building:Building

func init(o):
	super(o)
	if building:
		if CLASS not in building.staff:
			if num>0:
				building.staff[CLASS]=num
		else:
			building.staff[CLASS]+=num
			
func on_remove():
	if building:
		if CLASS in building.staff:
			building.staff[CLASS]-=num
