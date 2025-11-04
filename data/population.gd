class_name Population extends Resource

enum CLASS{MONK,SOLDIER,ARTIST,FOLLOWER,UNDERCLASS}

var people:Dictionary[CLASS,Pop]
var territory:Territory
var vitamins:Dictionary[Stuff.VITAMINS,float]
var starvation:int
var health=0
var consumed_this_turn={}
var clothing_need:float=2
var fuel_need:float=2

func create(b:Beliefs,t:Territory):
	territory=t
	for x in 5:
		people[x]=Pop.new()
		people[x].create(b,x,t)
	for x in Stuff.VITAMINS.values():
		vitamins[x]=5


func end_turn():
	consume()		
	consume_clothes_and_fuel()
		
func get_pop_stats():
	var d = {}
	for x in people:
		d[x]=people[x].get_stats()
	return d
	
func get_creativity(p:Population.CLASS):
	return people[p].get_creativity()
	
func get_piety(p:Population.CLASS):
	return people[p].piety
	
func get_happiness(p:Population.CLASS):
	return people[p].happiness	

func get_loyalty(p:Population.CLASS):
	return people[p].loyalty

func get_individualism(p:Population.CLASS):
	return people[p].individualism

func get_militarism(p:Population.CLASS):
	return people[p].militarism

func get_health(p:Population.CLASS):
	return people[p].health
	
	
func split(c:CLASS, a:int):
	if people[c].persons-a>0:
		return false
	var party = Pop.new()
	party.CLASS=c
	party.persons=a
	people[c].change_persons(-a)
	party.beliefs=people[c].beliefs.duplicate()
	return party

func get_persons(c:CLASS):
	return people[c].persons
	
func get_population():
	var p=0
	for x in people:
		p+=people[x].persons
	return p
	
func get_population_breakdown():
	var breakdown = {}
	for x in people:
		breakdown[x]=people[x].persons
	return breakdown
	
func change_persons(c:CLASS,a:int):
	return people[c].change_persons(a)
	
func merge_population(p:Population):
	for x in p.people:
		change_persons(x,p.people[x].persons)
	
func join_traveling_party(d:Dictionary[Population.CLASS,int]):
	
	var new_population=Population.new()
	for x in d:
		var new_pop=Pop.new()
		new_pop.CLASS=x
		new_pop.beliefs=people[x].beliefs.duplicate()
		new_pop.persons=d[x]
		new_population.people.append(new_pop)
		travelers_leave(new_population)
	return new_population

func travelers_leave(p:Population):
	for x in p.people:
		change_persons(x,-p.people[x].persons)
	pass

func merge_beliefs(p:Population):
	for x in people:
		if x in p.people:
			var pA=people[x].persons
			var pB=p.people[x].persons
			people[x].beliefs.militancy = ((people[x].beliefs.militancy*pA)+(p.people[x].beliefs.militancy*pB))/(pA+pB)
			people[x].beliefs.individualism = ((people[x].beliefs.individualism*pA)+(p.people[x].beliefs.individualism*pB))/(pA+pB)
			people[x].beliefs.materialism = ((people[x].beliefs.materialism*pA)+(p.people[x].beliefs.materialism*pB))/(pA+pB)
			people[x].beliefs.creativity = ((people[x].beliefs.creativity*pA)+(p.people[x].beliefs.creativity*pB))/(pA+pB)
			people[x].beliefs.happiness = ((people[x].beliefs.happiness*pA)+(p.people[x].beliefs.happiness*pB))/(pA+pB)
			people[x].beliefs.loyalty = ((people[x].beliefs.loyalty*pA)+(p.people[x].beliefs.loyalty*pB))/(pA+pB)
			people[x].beliefs.piety = ((people[x].beliefs.piety*pA)+(p.people[x].beliefs.piety*pB))/(pA+pB)
		
func consume():
	var need = get_population()/10
	var fulfilled = {}
	for x in Stuff.VITAMINS:
		fulfilled[x]=false
	for x in vitamins:
		vitamins[x]=clamp(vitamins[x]-1,0,vitamins[x]-1)
	while need>0:
		for food in territory.stockpile.food_order:
			if food in territory.edible_food:
				if territory.stockpile.remove_stuff(food,1):
					for v in food.vitamins:
						vitamins[v]+=1
						fulfilled[v]=true
					need-=food.qualities[Stuff.QUALITIES.FOOD]
					if food.name not in consumed_this_turn:
						consumed_this_turn[food]=1
					else:
						consumed_this_turn[food]+=1
					if need<=0:
						break
			var gotten_food = territory.stockpile.get_edible_food()
			if gotten_food.is_empty():
				starvation+=need
				need = 0
				break
	var health_mod=0
	var growth=0
	if starvation>0:
		health_mod-=starvation/2
		for x in people:
			people[x].hunger+=1	
	else:
		starvation=0	
		for x in people:
			people[x].hunger=0
	
	if need<0: 
		growth=need*-1
	var gotten_food = territory.stockpile.get_edible_food()
	growth+=gotten_food.size()*.3
	for v in fulfilled:
		if fulfilled[v]==false:
			for food in gotten_food:
				if food.vitamins.has(v):
					fulfilled[v]=true
	for v in fulfilled:
		if fulfilled[v]==false:
			health_mod-=.1
		else:
			health_mod+=.1
	health+=health_mod
	check_health()
	if !change_persons(Population.CLASS.FOLLOWER,growth):
		if growth<0:
			people[Population.CLASS.FOLLOWER].persons=0
		else:
			people[Population.CLASS.FOLLOWER].persons=territory.pop_cap[Population.CLASS.FOLLOWER]
	if growth<0:
		people[Population.CLASS.UNDERCLASS].persons-=growth
	
func check_health():
	pass
		
func consume_clothes_and_fuel():
	if clothing_need>0:
		clothing_need-=.5
	if clothing_need<=0:
		var stock = territory.stockpile.other_order
		var clothes_order=[]
		var fuel_order=[]
		for x in stock:
			if x not in territory.forbidden_consumption:
				if x.qualities.has(Stuff.QUALITIES.CLOTHES):
					clothes_order.append(x)
				if x.qualities.has(Stuff.QUALITIES.FUEL):
					fuel_order.append(x)
		for x in clothes_order:
				for y in territory.stockpile.stuff[x]:
					if territory.stockpile.remove_stuff(x,1):
						clothing_need+=x.qualities[Stuff.QUALITIES.CLOTHES]*2
						if clothing_need>0:
									break
				if clothing_need>0:
					break
		if clothing_need<=0:
			for x in people:
				people[x].beliefs.change_happiness()
