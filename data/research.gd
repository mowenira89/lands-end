class_name Research extends Resource

@export var name:String
@export var CLASS:Population.CLASS
@export var unlocked_buildings:Array[String]
@export var unlocked_recipes:Array[String]
@export var buffs:Array[Buff]
@export var exp_to_unlock:float
@export var experience:float
@export var prereq:Array[Research]
@export var unlocked:bool
@export var difficulty:float
@export var hint:String
@export var message:String


func add_exp(a:float,b:Building):
	if !unlocked:
		if !prereq.is_empty():
			for x in prereq:
				if ResearchManager.research[x]==false:
					return false
		var mod = 0
		for x in ResearchManager.research_buffs:
			mod+=x.research_boost()
		experience+=a+(a*mod)
		if experience>=exp_to_unlock:
			check_inspiration(b)
		
func unlock():
	ResearchManager.research[self]=true
	for x in unlocked_buildings:
		GM.unlock_building(x)
	for x in unlocked_recipes:
		GM.unlock_recipe(x)

func check_inspiration(b:Building):
	var to_beat=difficulty
	to_beat+=(experience-exp_to_unlock/2)
	to_beat+=b.district_location.territory.population.people[CLASS].get_stat(Beliefs.STATS.CREATIVITY)*7
	if randi_range(0,100)<to_beat:
		unlock()
