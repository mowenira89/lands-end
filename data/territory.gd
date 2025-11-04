class_name Territory extends Resource

@export var name:String
@export var cell:Vector2i
@export var districts:Array[District]
@export var NPCs:Array=[]
@export var population:Population
@export var stockpile:Stockpile
@export var discovered_resources:Array[Stuff]
@export var discovered_game:Array[Species]
@export var discovered_flora:Array[Species]
@export var discovered_fish:Array[Species]
@export var discovered_forage:Array[Stuff]
@export var pop_cap:Dictionary[Population.CLASS,int]={}
@export var nymphoi_culture:Beliefs
@export var buffs:Array[Buff]
@export var edible_food:Array[Stuff]
@export var forbidden_consumption:Array[Stuff]
@export var popularity:float
@export var jobs:Dictionary[Population.CLASS,int]={}

func create(c:Vector2i,b:Beliefs):
	cell=c
	nymphoi_culture=b
	create_districts()
	population = Population.new()
	var beliefs = Beliefs.new()
	population.create(beliefs,self)
	stockpile=Stockpile.new()
	stockpile.territory=self
	for x in Population.CLASS.values():
		pop_cap[x]=10
		jobs[x]=0
	
	
func create_districts():
	for x in 8:
		var nd = District.new()
		nd.create(self,x)
		districts.append(nd)

func survey(r:District):
	var d = r.biome
	for x in d.fauna:
		if x not in discovered_game:
			discovered_game.append(x)
	for x in d.flora:
		if x not in discovered_flora:
			discovered_flora.append(x)
	for x in d.mineables:
		discovered_resources.append(x)
	for x in d.forage:
		discovered_forage.append(x)
	r.surveyed=true
	return r


func add_unit(u:Unit):
	NPCs.append(u)
	
func settle(u:Unit):
	population = u.followers

func appoint_workers():
	var ratios = {}
	var have = population.get_population_breakdown()
	var needed = {}
	var to_appoint = {}
	for x in Population.CLASS:
		needed[x]=0
		to_appoint[x]=0
		ratios[x]=0
	for x in districts:
		if x.building!=null:
			for y in x.building.staff:
				needed[y]+=x.building.staff[y]
	for x in needed:
		if needed[x]<=have[x]:
			to_appoint[x]=needed[x]
		else:
			ratios[x] = float(population.get_persons(x))/needed[x]
	for x in districts:
		if x.building!=null:
			for c in x.building.staff:
				if needed[x]>have[x]:
					x.building.staff_appointed[c]=x.building.staff[c]*ratios[c]
				else:
					x.building.staff_appointed[c]=x.staff[c]
