extends Node

#this is Research,bool whether it is unlocked or not
var research:Dictionary[Research,bool]
var research_buffs:Array[Buff]
var research_by_name:Dictionary[String,Research]

func _ready():
	set_all_research()
	
func set_all_research():
	var path = "res://resources/research/"
	var dir = ResourceLoader.list_directory(path)
	for x in dir:
		var r = load(path+x).duplicate() as Research
		research[r]=false
		if r.unlocked:
			research[r]=true
		research_by_name[r.name]=r
