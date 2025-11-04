class_name EndTurnWindow extends ColorRect
@onready var end_turn_messages: VBoxContainer = $MarginContainer/EndTurnMessages

var messages=[]

func _ready():
	GM.send_message.connect(add_message)
	GM.next_turn_start.connect(update_window)
	
func add_message(s:String):
	messages.append(s)

func update_window():

	visible=true
	
	for x in end_turn_messages.get_children():
		x.queue_free()
	var turns_label=Label.new()
	end_turn_messages.add_child(turns_label)
	turns_label.text = "Turn "+str(GM.turn)
	for x in messages:
		var label = Label.new()
		end_turn_messages.add_child(label)
		label.text=x
	messages.clear()



func _on_continue_button_pressed() -> void:
	visible=false
