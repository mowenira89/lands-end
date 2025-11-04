extends Node

var species:Dictionary[String,Species]

var species_by_terrain:Dictionary[Biome.TERRAIN,Array]

var species_by_kind:Dictionary[Species.KIND,Array]

var species_by_diet:Dictionary[Species.DIET,Array]

var buildings:Dictionary[String,Building]

var food:Array[Stuff]

#recipe_id,Recipe
var recipes:Dictionary[String,Recipe]

var stuff:Dictionary[String,Stuff]

var forage:Dictionary[Stuff,float]

var mineables:Dictionary[Stuff,float]

var crops:Dictionary[String,Crop]

func _ready() -> void:
	
	set_species()
	set_buildings()
	set_recipes()
	set_stuff()
	set_crops()
	
func set_species():
	var path = "res://resources/species/"
	var dir = ResourceLoader.list_directory(path)
	for x in dir:
		var new_species = load(path+x)
		if new_species:
			species[new_species.name]=new_species
		for t in new_species.habitat:
			if t not in species_by_terrain.keys():
				species_by_terrain[t]=[new_species]
			else:
				species_by_terrain[t].append(new_species)
		if new_species.kind not in species_by_kind:
			species_by_kind[new_species.kind]=[new_species]
		else:
			species_by_kind[new_species.kind].append(new_species)
		if new_species.diet not in species_by_diet:
			species_by_diet[new_species.diet]=[new_species]
		else:
			species_by_diet[new_species.diet].append(new_species)


func set_buildings():
	var path = "res://resources/buildings/"
	var dir = ResourceLoader.list_directory(path)
	for x in dir:
		var new_building=load(path+x)
		buildings[new_building.name]=new_building
	
		
func set_stuff():
	var path = "res://resources/stuff/"
	var dir = ResourceLoader.list_directory(path)
	for x in dir:
		var new_stuff=load(path+x)
		stuff[new_stuff.name]=new_stuff
		if new_stuff.qualities.has(Stuff.QUALITIES.FORAGE):
			forage[new_stuff]=new_stuff.qualities[Stuff.QUALITIES.FORAGE]	
		if new_stuff.qualities.has(Stuff.QUALITIES.MINEABLE):
			mineables[new_stuff]=new_stuff.qualities[Stuff.QUALITIES.MINEABLE]
		if new_stuff.qualities.has(Stuff.QUALITIES.FOOD):
			food.append(new_stuff)
			
func set_recipes():
	var path = "res://resources/recipes/"
	var dir = ResourceLoader.list_directory(path)
	for x in dir:
		var new_recipe=load(path+x)
		recipes[new_recipe.recipe_id]=new_recipe
		

func set_crops():
	var path = "res://resources/crops/"
	var dir = ResourceLoader.list_directory(path)
	for x in dir:
		var new_crop=load(path+x)
		crops[new_crop.name]=new_crop
		
