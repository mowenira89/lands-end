class_name NeedsMineableCondition extends Condition

func check(d:District)->bool:
	if d.biome.mineables.is_empty():
		return false
	return true
