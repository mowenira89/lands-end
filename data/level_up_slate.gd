class_name LevelUpSlate extends Resource

@export var upgrade_slots:int
@export var production_slots:int
@export var sectors_permitted:int
@export var pop_cap:Dictionary[Population.CLASS,int]
@export var unlock_buildings:Array[String]
@export var unlock_recipe:Array[String]
@export var buff:Array[Buff]

func apply(b:Building):
	b.upgrade_slots+=upgrade_slots
	b.production_slots+=production_slots
	for x in unlock_buildings:
		GM.unlock_building(x)
	for x in unlock_recipe:
		RM.recipes[x].unlocked=true
	
