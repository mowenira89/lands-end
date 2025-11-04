class_name Stockpile extends Resource

@export var stuff:Dictionary[Stuff,float]
@export var capacity:int=100
@export var food_order:Array[Stuff]
@export var animal_order:Array[Stuff]
@export var other_order:Array[Stuff]
@export var permitted_consumption:Dictionary[Stuff,bool]={}
@export var territory:Territory

func add_stuff(s:Stuff,a:float):
	if s not in stuff:
		stuff[s]=a
		if s.qualities.has(Stuff.QUALITIES.FOOD):
			if s not in territory.edible_food:
				territory.edible_food.append(s)
			food_order.append(s)
		elif s.animal:
			animal_order.append(s)
		else:
			other_order.append(s)
		permitted_consumption[s]=true
	else:
		stuff[s]=clamp(stuff[s]+a,0,capacity)
	
		
func remove_stuff(s:Stuff,a:float):
	if s not in stuff:
		return false
	else:
		if stuff[s]-a<0:
			return false
		else:
			stuff[s]-=a
			
			return true

func check_stuff_amount(s:Stuff,a:float=0):
	if s not in stuff:
		return false
	elif a==0:
		return stuff[s]
	else:
		if stuff[s]>=a:
			return true
		else:
			return false

func add_to_other_stockpile(a:Stockpile,b:Stockpile):
	for x in a.stuff:
		b.add_stuff(x,a.stuff[x])
	a.clear()
	
func clear():
	stuff.clear()

func get_food():
	var r = []
	for x in stuff:
		if stuff[x]>0 and Stuff.QUALITIES.FOOD in x.qualities.keys():
			r.append(x)
	return r

func get_edible_food():
	var r = []
	for x in stuff:
		if stuff[x]>0 and Stuff.QUALITIES.FOOD in x.qualities.keys() and x in territory.edible_food:
			r.append(x)
	return r

func get_not_food():
	var r = []
	for x in stuff:
		if Stuff.QUALITIES.FOOD not in x.qualities.keys() and stuff[x]>0:
			if x.animal:
				pass
			else:
				r.append(x)
	return r
	
func get_animals():
	var r = []
	for x in stuff:
		if x.animal and stuff[x]>0:
			r.append(x)
	return r

func get_of_quality(q:Stuff.QUALITIES):
	var r = []
	for x in stuff:
		if x.qualities.has(q):
			r.append(x)
	return r
	
