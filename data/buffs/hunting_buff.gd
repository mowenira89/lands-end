class_name HuntingBuff extends Buff

@export var amt:float
@export var kind:Array[Species.KIND]

func hunting_efficiency(a:float,b:Building,x:Species):
	if !kind.is_empty():
		if x.kind==kind[0]:
			return a+amt
	else:
		return a+amt
