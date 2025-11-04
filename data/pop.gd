class_name Pop extends Resource


var CLASS: Population.CLASS
var beliefs:Beliefs
var persons:int
var health:float
var hunger:float
var territory:Territory

func create(b:Beliefs,c:Population.CLASS,t:Territory):
	CLASS=c
	beliefs=b.duplicate()
	beliefs.create(CLASS)
	territory=t

func change_persons(a:int):
	if persons+a<0:
		return false
	if persons+a>territory.pop_cap[CLASS]:
		return false
	persons+=a
	return true
	
func get_stat(s:Beliefs.STATS):
	return beliefs.stats[s]
	
func get_all_stats():
	return beliefs.stats
	
