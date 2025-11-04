class_name NeedsRiverCondition extends Condition

func check(d:District)->bool:
	if d.biome.rivers:
		return true
	else:
		return false	
