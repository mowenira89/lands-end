class_name BuildEffect extends Effect

@export var building:Building
@export var district:District

func init():
	for x in building.construcion_staff:
		district.territory.change_jobs(x,building.construcion_staff[x])
	for x in building.construction_cost:
		district.territory.stockpile.remove_stuff(x,building.construction_cost[x])
	district.construction=building.turns_to_build
	GM.update_menus.emit()
	
func per_turn():
	district.construction-=1

func on_removal():
	for x in building.construcion_staff:
		district.territory.change_jobs(x,-building.construcion_staff[x])
	if district.construction>0:
		for x in building.construction_cost:
			district.territory.stockpile.add_stuff(x,building.construction_cost[x])
		district.construction=0
		GM.update_menus.emit()
	else:
		district.building=building.duplicate()
		district.building.init(district)
		district.territory.pop_cap[building.pop_type]+=building.pop_cap
