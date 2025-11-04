class_name Stuff extends Resource

enum VITAMINS {A,B,C,D,K,Q,Z}
enum QUALITIES {FOOD,FUEL,BUILD,CLOTHES,MEDICINE,LUXURY,FORAGE,MINEABLE,SACRED,OFFENSE,DEFENSE,ALCHEMIC}
enum FOOD{PROTEIN,FRUIT,VEG,GRAIN}

@export var name:String
@export var qualities:Dictionary[QUALITIES,float]
@export var vitamins:Array[VITAMINS]
@export var animal:Species
@export var plant:Species
@export var value:float
@export var mineable_from:Array[Biome.TERRAIN]
@export var exp_to:Array[String]
