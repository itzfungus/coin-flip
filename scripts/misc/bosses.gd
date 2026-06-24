extends Node2D

var bb_count : int = 0

func connect_to_other(index: bool):
	if not index:
		get_child(0).ded.connect(get_child(1).rage)
	else: 
		get_child(0).ded.connect(get_child(1).rage)
