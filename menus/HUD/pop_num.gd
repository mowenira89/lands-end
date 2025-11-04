class_name PopNum extends Label

@onready var anim: AnimationPlayer = $AnimationPlayer

func blink():
	anim.play("blink")
	
func set_num(i:int):
	text=str(i)
