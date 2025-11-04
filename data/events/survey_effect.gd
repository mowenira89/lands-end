class_name SurveyEffect extends Effect

@export var district:District

func init():
	district.territory.jobs[Population.CLASS.FOLLOWER]+=2
	GM.update_menus.emit()

func per_turn():
	var d = district.territory.survey(district)
	var s = "Survey of district "+str(district.index+1)+" in "+district.territory.name+" complete."
	GM.send_message.emit(s)

func on_removal():
	district.territory.jobs[Population.CLASS.FOLLOWER]-=2
	GM.update_menus.emit()
