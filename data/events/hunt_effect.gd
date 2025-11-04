class_name HuntEffect extends Effect

@export var building:Building
@export var targets:Dictionary
@export var total_weight:float


func per_turn():
	var territory = building.district_location.territory
	var r = randf_range(0,total_weight)
	var cumulative=0
	for x in targets:
		cumulative+=targets[x]
		if r<=cumulative:
			var loot = x
			if loot is Stuff:
				var experience = (100-loot.qualities[Stuff.QUALITIES.FORAGE])/10
				territory.stockpile.add_stuff(loot,1)
				for y in loot.exp_to:
					ResearchManager.research_by_name[y].add_exp(experience,building)
				building.get_exp(experience)
			elif loot is Species:
				var hunt_efficiency=randf_range(0,100)
				var em=0
				if loot.habitat[0]==Biome.TERRAIN.WATER:
					for b in ResearchManager.research_buffs:
						em+=b.fishing_efficiency(building,loot)
					for b in building.buffs:
						em+=b.fishing_efficiency(building,loot)
					for b in building.district_location.territory.buffs:
						em+=b.fishing_efficiency(building,loot)
				else:
					for b in ResearchManager.research_buffs:
						em+=b.hunting_efficiency(building,loot)
					for b in building.buffs:
						em+=b.hunting_efficiency(building,loot)
					for b in building.district_location.territory.buffs:
						em+=b.hunting_efficiency(building,loot)
				hunt_efficiency+=hunt_efficiency*em
				var hunted_offense = loot.offense*10
				var hunted_speed = loot.speed*10
				var experience = loot.offense/2
				if hunt_efficiency<hunted_speed:
					if randi_range(0,100)>hunted_speed:
						if hunt_efficiency<hunted_offense:
							if randi_range(0,100)<hunted_offense:
								territory.population.change_persons(Population.CLASS.FOLLOWER,1)
								GM.send_message.emit("Lost a man hunting in "+territory.name)
						else:
							for y in loot.kill_produce:
								territory.stockpile.add_stuff(y,loot.kill_produce[y])
								for e in y.exp_to:
									ResearchManager.research_by_name[e].add_exp(loot.kill_produce[y],building)
							building.get_exp(1)
				else:
					if hunt_efficiency<hunted_offense:
						if randi_range(0,100)<hunted_offense:
							territory.population.change_persons(Population.CLASS.FOLLOWER,1)
							GM.send_message.emit("Lost a man hunting in "+territory.name)
						else:
							for y in loot.kill_produce:
								territory.stockpile.add_stuff(y,loot.kill_produce[y])
								for e in y.exp_to:
									ResearchManager.research_by_name[e].add_exp(loot.kill_produce[y],building)
							building.get_exp(1)
					else:
						for y in loot.kill_produce:
							territory.stockpile.add_stuff(y,loot.kill_produce[y])
							for e in y.exp_to:
								ResearchManager.research_by_name[e].add_exp(loot.kill_produce[y],building)
						building.get_exp(1)
			break
		
		
