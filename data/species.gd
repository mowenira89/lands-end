class_name Species extends Resource

enum KIND {NYMPHOI,MAMMAL,BIRD,REPTILE,AMPHIBIAN,FISH,ARTHROPOD,MOLLUSK,INSECT,FLORA,GERM}
enum DIET {OMNIVORE,CARNIVORE,HERBIVORE,INSECTIVORE,PHOTOSYNTHESIS,PARASITE}

@export var name:String
@export var kind:KIND
@export var diet:DIET
@export var habitat:Array[Biome.TERRAIN]
@export var kill_produce:Dictionary[Stuff,float]
@export var harvest_produce:Dictionary[Stuff,float]
@export var special_produce:Array[Stuff]
@export var pop_factor:float
@export var offense:float
@export var defense:float
@export var speed:float
@export var domestic_difficulty:float
@export var rarity:float
@export var steed:bool
@export var game:bool
@export var crop:Crop
