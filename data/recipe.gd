class_name Recipe extends Resource

@export var name:String
@export var recipe_id:String
@export var turns:int=1
@export var input:Dictionary[Stuff,int]
@export var output:Dictionary[Stuff,int]
@export var unlocked:bool
@export var exp_to:Array[String]
@export var exp_value:float=1
