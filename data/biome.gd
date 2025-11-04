class_name Biome extends Resource

enum TERRAIN {FIELD,BARREN,SWAMP,FOREST,HILLS,WATER,OCEAN}

@export var terrain:TERRAIN
@export var water:float
@export var vitamins:Dictionary[Stuff.VITAMINS,float]
@export var rivers:bool
@export var wood:float
@export var flora:Dictionary[Species,float]
@export var fauna:Dictionary[Species,float]
@export var mineables:Dictionary[Stuff,int]
@export var forage:Dictionary[Stuff,float]
@export var fish:Dictionary[Species,float]

func create():
	terrain=randi_range(0,TERRAIN.size()-3)
	if terrain==TERRAIN.BARREN:
		water=randi_range(0,100)
	elif terrain==TERRAIN.SWAMP:
		water=randi_range(8000,20000)
	else:
		water=randi_range(3000,10000)
	set_flora_and_fauna()
	rivers=randi_range(0,1)

	for x in Stuff.VITAMINS:
		vitamins[Stuff.VITAMINS.get(x)]=randi_range(100,500)
		
	set_forage()
	set_mineables()
	
func set_forage():
	for x in RM.forage:
		if terrain in x.mineable_from:
			if randi_range(0,100)<x.qualities[Stuff.QUALITIES.FORAGE]:
				forage[x]=RM.forage[x]

	
func set_mineables():
		var potential=[]
		for x in RM.mineables:
			if terrain in x.mineable_from:
				potential.append(x)
		for x in potential:
			if randi_range(0,100)<RM.mineables[x]:
				mineables[x]=randi_range(1000,100000)
				break
func set_flora_and_fauna():
	var species = RM.species_by_terrain[terrain]
	for x in species:
		if randi_range(0,100)<x.rarity:
			if x.kind==Species.KIND.FLORA:
				flora[x]=x.rarity
			else:
				fauna[x]=x.rarity
	var fishes = RM.species_by_terrain[TERRAIN.WATER]
	for x in fishes:
		if randi_range(0,100)<x.rarity:
			fish[x]=x.rarity
