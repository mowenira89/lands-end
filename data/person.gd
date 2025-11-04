class_name Person extends Resource

enum SPECIES {Human, Dryad, Naiad, Fey, Gnome, Djinn}


@export var title:String
@export var name:String
@export var species:SPECIES
@export var CLASS:Population.CLASS
@export_multiline var description:String
@export var image:Texture2D
@export var beliefs:Beliefs
@export var belief_mods:Dictionary
@export var offense:float
@export var defense:float
@export var speed:float
@export var wealth:int=0
@export var is_boss_of:Building
@export var is_duke_of:Territory
@export var boss_buffs:Array[Buff]
@export var duke_buffs:Array[Buff]
@export var level:int
