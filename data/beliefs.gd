class_name Beliefs extends Resource

enum STATS{MILITANCY,INDIVIDUALISM,CREATIVITY,HAPPINESS,PIETY,LOYALTY}

var stats:Dictionary[STATS,float] = {
	0:0,
	1:0,
	2:0,
	3:0,
	4:0,
	5:0
}

func change_stat(s:STATS,a:float):
	stats[s]+=a
	stats[s]=clamp(stats[s],-1,1)

var militancy:float=0:
	set(value):
		militancy=clamp(value,-1,1)
	
var individualism:float=0:
	set(value):
		individualism=clamp(value,-1,1)
		
var creativity:float=0:
	set(value):
		creativity=clamp(value,-1,1)
		
var happiness:float=0:
	set(value):
		happiness=clamp(value,-1,1)
		
var loyalty:float=0:
	set(value):
		loyalty=clamp(value,-1,1)
		
var piety:float=0:
	set(value):
		piety=clamp(value,-1,1)

func create(c:Population.CLASS):
	match c:
		Population.CLASS.MONK:
			creativity-=1
			piety+=1
		Population.CLASS.SOLDIER:
			militancy+=1
		
func create_random_culture():
	var l = [militancy,creativity,individualism,happiness,loyalty,piety]
	for x in l:
		x=randf_range(-1,1)
	
