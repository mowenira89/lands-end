class_name ResearchBoost extends Buff

@export var research:Array[Research]
@export var amount:float

func research_boost(r:Research):
	if !research.is_empty():
		if r not in research:
			return 0
	return amount
