class_name Message extends ColorRect
@onready var label: Label = $MarginContainer/Label

func _ready():
	GM.alert.connect(alert)
	
func alert(s:String):
	label.text=s
	visible=true
	await get_tree().create_timer(2).timeout
	visible=false
	
