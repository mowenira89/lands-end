class_name BuildingWaterNeed extends Node

func check(d:District):
	if d.biome.rivers:
		return true
	else:
		var cell = d.territory.cell
		var surrounding = GM.board.ground.get_surrounding_cells(cell)
		if surrounding.size()<6:
			return true
	return false
