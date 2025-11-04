class_name Building extends Resource

enum TYPE{CAMP,FARM,WORKSHOP,SCHOOL,TEMPLE,STUDIO,POWER,MINE,HOUSING,DEFENSE}

@export var image:Texture2D
@export var name:String
@export var building_type:TYPE
@export var desc:String
@export var construction_cost:Dictionary[Stuff,int]
@export var construcion_staff:Dictionary[Population.CLASS,int]
@export var turns_to_build:int
@export var staff:Dictionary[Population.CLASS,int]
@export var recipes:Array[Recipe]
@export var production_slots:int
@export var upgrade_slots:int
@export var upgrade_buildings:Array[Building]
@export var pop_cap:int
@export var pop_type:Population.CLASS
@export var hp:float=100
@export var experience:float
@export var level:int=1
@export var event_history:Dictionary[String,int]
@export var buffs:Array[Buff]
@export var level_up_slates:Array[LevelUpSlate]
@export var district_location:District
@export var district_needs:int=0
@export var district_limit:int=0
@export var districts:Array[District]
@export var district_type:District.KIND
@export var producing_this_turn:Array
@export var fields:Array=[]
@export var hunt:bool
@export var fish:bool
@export var gather:bool
@export var chop_wood:bool
@export var allowed_game:Array[Species]
@export var allowed_gatherables:Array
@export var allowed_fish:Array[Species]
@export var construction_level:float=1
@export var this_building_recipes:Dictionary[String,Recipe]
@export var obtaining:Array[String]=[]
@export var hunt_anything:bool
@export var fish_anything:bool
@export var gather_anything:bool
@export var turn_til_recipe_completes:Array[float]
@export var building_buffs:Array[Buff]
@export var boss:Person
@export var crop_growth_this_turn:Array[float]=[0,0,0,0,0,0]
@export var build_conditions:Array[Condition]
@export var upgrade_only:bool
@export var upgrade_buffs:Array[Buff]
@export var extention_construction:Array[int]=[0,0,0,0]
@export var extentions:Array[Building]=[null,null,null,null]
@export var extention_message:String
@export var pollution_generated:float
@export var staff_appointed:Dictionary[Population.CLASS,int]={}

func init(district:District):
	district_location=district
	producing_this_turn.resize(6)
	obtaining.resize(6)
	fields.resize(3)
	for x in staff:
		district_location.territory.jobs[x]+=staff[x]
	turn_til_recipe_completes.resize(6)
	hp=construction_level*50
	for x in recipes:
		this_building_recipes[x.name]=x
	if district_needs>0:
		district_location.kind=district_type


func level_up():
	level+=1
	level_up_slates[level].apply(self)
	experience=0

func get_exp(a:int):
	experience+=a
	if experience>=level*50:
		level_up()
	

func end_turn():
	var stockpile=district_location.territory.stockpile
	if !fields.is_empty():
		for x in fields:
			if x is Crop:
				grow_crop(fields.find(x))
	for x in range(0,producing_this_turn.size()-1):
		var ptt = producing_this_turn[x]
		var ttb = turn_til_recipe_completes[x]
		if !ptt is Recipe:
			if ptt in ["Hunt","Fish","Gather"]:
				hunt_fish_gather(ptt)
			if ptt=="Chop Wood":
				_chop_wood()
			if ptt=="Obtain":
				obtain(x)
		elif ptt is Recipe:
			if ttb==ptt.turns:
				var proceed=true
				for y in ptt.input:
					if !stockpile.check_stuff_amount(y,ptt.input[y]):
						proceed=false
						break
				if !proceed:
					break
				else:
					for s in ptt.input:
						stockpile.remove_stuff(s, ptt.input[s])
			var turns_increase=1
			for y in staff_appointed:
				if staff_appointed[y]<staff[y]:
					turns_increase-=.3
				if staff_appointed[x]==0:
					turns_increase=0
			turn_til_recipe_completes[x]-=clamp(turns_increase,0,1)
			if turn_til_recipe_completes[x]==0:
				for s in ptt.output:
					stockpile.add_stuff(s,ptt.output[s])
				for z in ptt.exp_to:
					ResearchManager.research_by_name[z].add_exp(ptt.exp_value,self)
				get_exp(ptt.exp_value)
				turn_til_recipe_completes[x]=ptt.turns
	GM.update_menus.emit()
							
		


func get_activity(i:int):
	if producing_this_turn[i] is String:
		return producing_this_turn[i]
	elif producing_this_turn[i] is Recipe:
		return producing_this_turn[i].name


func hunt_fish_gather(hfg:String):
	var total_weight=0
	var targets = {}
	var weights = {}
	var wild_districts = []
	if ResearchManager.research[ResearchManager.research_by_name["Long Range Hunting"]]:
		for x in district_location.territory.districts:
			if x.kind==District.KIND.WILD:
				wild_districts.append(x)
	else:
		if district_location.kind==District.KIND.WILD:
			wild_districts.append(district_location)
	for d in wild_districts:
		match hfg:
			
			"Hunt":
				for x in allowed_game:
					if x in d.biome.fauna:
						if x not in targets:
							targets[x]=d.biome.fauna[x]
						else:
							targets[x]+=d.biome.fauna[x]
						if x not in weights:
							weights[x]=1
						else:
							weights[x]+=1
				var fauna = d.biome.fauna
				for y in fauna:
					total_weight+=d.biome.fauna[y]
				if hunt_anything: 
					for u in d.biome.fauna:
						if u not in allowed_game:
							if u not in targets:
								targets[u]=d.biome.fauna[u]
							else:
								targets[u]+=d.biome.fauna[u]
							if u not in weights:
								weights[u]=1
							else:
								weights[u]+=1
			"Gather":
				for x in allowed_gatherables:
					if x in d.biome.forage:
						if x not in targets:
							targets[x]=d.biome.forage[x]
						else:
							targets[x]+=d.biome.forage[x]
						if x not in weights:
							weights[x]=1
						else:
							weights[x]+=1
				var forage = d.biome.forage
				for y in forage:
					total_weight+=forage[y]
				if hunt_anything: 
					for u in forage:
						if u not in allowed_gatherables:
							if u not in targets:
								targets[u]=forage[u]
							else:
								targets[u]+=forage[u]
							if u not in weights:
								weights[u]=1
							else:
								weights[u]+=1
			"Fish":
				for x in allowed_fish:
					if x in d.biome.fish:
						if x not in targets:
							targets[x]=d.biome.fish[x]
						else:
							targets[x]+=d.biome.fish[x]
						if x not in weights:
							weights[x]=1
						else:
							weights[x]+=1
				var _fish = d.biome.fish
				for y in _fish:
					total_weight+=_fish[y]
				if hunt_anything: 
					for u in _fish:
						if u not in allowed_game:
							if u not in targets:
								targets[u]=_fish[u]
							else:
								targets[u]+=_fish[u]
							if u not in weights:
								weights[u]=1
							else:
								weights[u]+=1

	for x in targets:
		targets[x]/=weights[x]
	total_weight/=wild_districts.size()
	var hunt_effect = HuntEffect.new()
	hunt_effect.targets=targets
	hunt_effect.total_weight=total_weight
	hunt_effect.building=self
	var new_event = Event.new()
	new_event.effects.append(hunt_effect)
	GM.add_event(new_event)


func update_used_recipes(r:Recipe=null):
	if r!=null:
		this_building_recipes[r.name]=r
	else:
		for x in recipes:
			if x not in this_building_recipes and x.unlocked:
				this_building_recipes[x.name]=x

func destroy():
	for x in construction_cost:
		district_location.territory.stockpile.add_stuff(x,construction_cost[x]/2)
	district_location.building=null
	district_location.territory.pop_cap[pop_type]-=pop_cap
	for x in staff:
		district_location.territory.jobs[x]-=staff[x]
	GM.update_menus.emit()	

func grow_crop(i:int):
	var biome = district_location.territory.biome
	var crop = fields[i]
	if biome.water-crop.water_need<0:
		return false
	
	biome.water-=crop.water_need
	crop_growth_this_turn[i]+=.2
	for x in crop.produce.vitamins:
		if biome.vitamins[x]>0:
			biome.vitamins[x]-=1
			crop_growth_this_turn[i]+=.3
	var growth_mod=0
	for x in buffs:
		growth_mod+=x.crop_bonus(crop)
	for x in district_location.territory.buffs:
		growth_mod+=x.crop_bonus(crop)
	for x in ResearchManager.research_buffs:
		growth_mod+=x.crop_bonus(crop)
	crop_growth_this_turn[i]+=crop_growth_this_turn[i]*growth_mod		
	if GM.current_month in crop.harvest_months:
		district_location.territory.stockpile.add_stuff(crop.produce,crop_growth_this_turn[i])
	if GM.current_month==crop.harvest_months[crop.harvest_months.size()-1]:
		crop_growth_this_turn[i]=0

func add_buff(b:Buff):
	buffs.append(b)
	b.init(self)

func appoint_staff(pop:Population.CLASS,amount:int):
	staff_appointed[pop]=amount

func _chop_wood():
	var base_wood = clamp(level/2,1,level/2)
	var mod = 0
	for x in buffs:
		mod+=x.wood_bonus(self)
	for x in district_location.territory.buffs:
		mod+=x.wood_bonus(self)
	for x in ResearchManager.research_buffs:
		mod+=x.wood_bonus(self)
	if district_location.biome.terrain==Biome.TERRAIN.FOREST:
		mod+=1
	base_wood+=base_wood*mod
	district_location.territory.stockpile.add_stuff(RM.stuff["Wood"],base_wood)

func obtain(i:int):
	var subject = RM.species[obtaining[i]]
	var base = randi_range(0,100)
	var finding_mod = 0
	var capture_mod = 0
	var finding
	var _obtaining
	for x in buffs:
		finding_mod+=x.forage_bonus(self)
		capture_mod+=x.obtaining_bonus(self)
	for x in district_location.territory.buffs:
		finding_mod+=x.forage_bonus(self)
		capture_mod+=x.obtaining_bonus(self)
	for x in ResearchManager.research_buffs:
		finding_mod+=x.forage_bonus(self)
		capture_mod+=x.obtaining_bonus(self)
	finding = base+(base*finding_mod)
	if finding<subject.rarity:
		_obtaining=base+(base*capture_mod)
		_obtaining-=subject.domestic_difficulty
		if _obtaining>subject.offense*10:
			if subject.crop:
				if subject not in GM.unlocked_crops:
					GM.unlocked_crops.append(subject)
				GM.send_message.emit("Obtained a "+subject.name+" in "+district_location.territory.name+"!")
			else:
				district_location.territory.stockpile.add_stuff(RM.stuff[subject.name],1)
		else:
			GM.send_message.emit("Lost a man in "+district_location.territory.name+" trying to obtain a "+subject.name)		
			district_location.territory.population.change_persons(Population.CLASS.FOLLOWER,-1)
