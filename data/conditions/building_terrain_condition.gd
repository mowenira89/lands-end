class_name BuildingTerrainCondition extends Condition

@export var allowed_terrain:Array[Biome.TERRAIN]

func check(d:District)->bool:
	if d.biome.terrain in allowed_terrain:
		return true
	else:
		GM.alert.emit("Improper terrain.")
		return false
	
