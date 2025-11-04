class_name Buff extends Resource

var owner
var id


func init(o):
	owner=o

func hunting_efficiency(b:Building,x:Species):
	return 0

func fishing_efficiency(b:Building,x:Species):
	return 0
	
func wood_bonus(b:Building):
	return 0

func forage_bonus(b:Building):
	return 0

func obtaining_bonus(b:Building):
	return 0

func inspiration_bonus(r:Research):
	return 0
	
func experience_bonus(b:Building,r:Recipe=null,s:Stuff=null):
	return 0

func crop_bonus(crop):
	return 0

func on_remove():
	pass

func remove():
	on_remove()
	owner.buffs.erase(self)
