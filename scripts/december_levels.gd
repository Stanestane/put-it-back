extends RefCounted

static func build(g, id: int) -> void:
	match id:
		31: build_pipes(g)
		32: build_shirts(g)
		33: build_birds(g)

static func build_pipes(g) -> void:
	g.prompt = "JOIN THE PIPES!"
	# The fixed corners and crossing anchor a closed network. Each grid cell
	# is 640 units wide, and the elbow's ports share a pivot at (320, 320).
	var layout = [
		[[2,180],[3,180],[2,270]],
		[[1,90],[1,90],[1,90]],
		[[3,90],[4,0],[3,270]],
		[[1,90],[1,90],[1,90]],
		[[2,90],[3,0],[2,0]],
	]
	for row in layout.size():
		for column in layout[row].size():
			var type: int = layout[row][column][0]
			var angle: float = layout[row][column][1]
			var center := Vector2(610+column*640,1220+row*640)
			var sprite_size := Vector2(640,640)
			if type == 1: sprite_size.y = 370
			if type == 2:
				sprite_size = Vector2(506,506)
				center += Vector2(-67,-67).rotated(deg_to_rad(angle))
			var mode := "rotate" if type in [1,3] else "static"
			var pipe: Dictionary = g.add_piece("Pipe%d_Level31" % type,center,sprite_size,mode,angle)
			pipe.alpha_hit = true
	g.disturb()

static func build_shirts(g) -> void:
	g.prompt = "STRAIGHTEN THE STACKS!"
	var colors := [1,2,3,4,5]
	colors.shuffle()
	var shirts: Array[Dictionary] = []
	for row in 4:
		var y := 820+row*835
		var shelf := "Shelf_Bottom_Level32" if row == 3 else "Shelf_Level32"
		g.art(shelf,150,y,2200,920 if row == 3 else 820)
		for column in 3:
			var color: int = colors[(row*3+column)%colors.size()]
			for layer in 3:
				var center := Vector2(560+column*690,y+195+layer*187)
				var shirt: Dictionary = g.add_piece("Shirt%d_Level32" % color,center,Vector2(580,187),"move")
				shirt.alpha_hit = true
				shirts.append(shirt)
	var loose: Dictionary = shirts.pick_random()
	loose.pos = loose.home+Vector2(87*[-1,1].pick_random(),0)
	loose.target = loose.pos
	loose.faults = 1

static func build_birds(g) -> void:
	g.prompt = "MATCH THE BRANCH COLORS!"
	var leftmost := [880,410,1060,620,890,380]
	var perch_height := [830,1540,2290,3070,3800,4500]
	var first_color := randi_range(0,1)
	var birds: Array[Dictionary] = []
	for row in perch_height.size():
		var name := "Bird%d_Level33" % (1+(first_color+row)%2)
		for column in 3:
			var center := Vector2(leftmost[row]+column*330,perch_height[row]-232)
			var bird: Dictionary = g.add_piece(name,center,Vector2(285,480),"face")
			bird.correct_name = name
			bird.alpha_hit = true
			birds.append(bird)
	var odd_bird: Dictionary = birds.pick_random()
	odd_bird.name = "Bird2_Level33" if odd_bird.correct_name == "Bird1_Level33" else "Bird1_Level33"
	odd_bird.faults = 1
