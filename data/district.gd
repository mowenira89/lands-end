class_name District extends Resource

enum KIND {WILD,SACRED,AGRICULTURE,MILITARY,MINING,INDUSTRY}

@export var kind:KIND
@export var pollution:float
@export var building:Building
@export var building_dedicated_to:Building
@export var territory:Territory
@export var index:int
@export var building_under_construction:Building
@export var biome:Biome
@export var surveyed:bool=false
@export var construction:int
@export var mining:Stuff

func create(t:Territory,i:int):
	index=i
	territory=t
	biome=Biome.new()
	biome.create()
