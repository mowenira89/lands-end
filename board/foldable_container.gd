class_name ProductionContanier extends FoldableContainer
@onready var grid: HBoxContainer = $Grid

const FOLDABLE_BUTTON = preload("res://menus/folding_menu_button.tscn")
var index:int
signal emit_activity
var building:Building

func create(i:int,x:Array[String],b:Building):
	index=i
	building=b
	for a in x:
		var button = FOLDABLE_BUTTON.instantiate()
		grid.add_child(button)
		button.text=a
		button.emit_text.connect(_emit_activity)
	title=x[0]
	
func _emit_activity(s:String):
	title=s
	fold()
	emit_activity.emit(index)


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Right Click"):
		title="---"
		building.producing_this_turn[index]=null
		building.obtaining[index]=""
