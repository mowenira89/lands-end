class_name BuildExtentionEffect extends Effect

@export var building:Building
@export var extention:Building
@export var index:int

func init():
	for x in extention.construcion_staff:
		building.district_location.territory.jobs[x]+=building.construcion_staff[x]
	for x in building.construction_cost:
		building.district_location.territory.stockpile.remove_stuff(x,building.construction_cost[x])
	building.extention_construction[index]=extention.turns_to_build
	
func per_turn():
	building.extention_construction[index]-=1
	
func on_removal():
	for x in extention.construcion_staff:
		building.district_location.territory.jobs[x]-=building.construcion_staff[x]
	if building.extention_construction[index]>0:
		for x in building.construction_cost:
			building.district_location.territory.stockpile.add_stuff(x,building.construction_cost[x])		
	else:
		building.extentions[index]=extention
		for y in extention.upgrade_buffs:
			building.add_buff(y)
