extends RefCounted
const Stacks = preload("res://scripts/stack_puzzles.gd")
const References = preload("res://scripts/reference_levels.gd")
const November = preload("res://scripts/november_levels.gd")
const December = preload("res://scripts/december_levels.gd")
## Additional scenes composed from the supplied PNG exports.
static func build(g, id: int) -> void:
	match id:
		31,32,33:
			December.build(g,id)
			return
		17,27,28,29,30:
			November.build(g,id)
			return
		2:
			g.prompt = "STRAIGHTEN!"
			for r in 5:
				for c in 2:
					g.add_piece("Button%d_Level2" % (r*2+c+1),Vector2(907.5+c*685,1137.5+r*512.5),Vector2(400,400),"rotate")
			for i in 3:
				g.add_piece(["Button_close_Level2","Button_open_Level2","Button_alarm_Level2"][i],Vector2(737.5+i*512.5,3862.5),Vector2(400,400),"rotate")
		3,20,120:
			Stacks.build(g,id)
			return
		5:
			g.prompt = "DRAG TO THE CIRCLES!"
			# Centres measured from the eight circular baseplates in the artwork.
			g.interaction.planting_spots = [Vector2(750,1500),Vector2(1750,1500),
				Vector2(250,2000),Vector2(2250,2000),Vector2(250,3000),
				Vector2(2250,3000),Vector2(750,3500),Vector2(1750,3500)]
			for i in g.interaction.planting_spots.size():
				var p = g.add_piece("Bush_Level5",g.interaction.planting_spots[i],Vector2(500,500),"place")
				p.slot = i
			g.interaction.scatter_bushes()
			return
		6:
			g.prompt = "JOIN THE LINES!"
			var p = g.add_piece("Manhole_Level6",Vector2(1250,2500),Vector2(1200,1200),"rotate")
			p.step = 90.0
		7,107:
			g.prompt = "SWITCH UP!"
			g.background = "Background_Level7"
			var rows = 2 if id == 107 else 1
			var columns = 4 if id == 107 else 3
			for row in rows:
				var y = 2500 + (row-(rows-1)/2.0)*1036
				for i in columns:
					var x = 1250 + (i-(columns-1)/2.0)*(490 if id == 107 else 600)
					g.add_piece("Switch_Frame_Level7",Vector2(x,y),Vector2(490,936))
					g.add_piece("Switch_Lever_Level7",Vector2(x,y-60),Vector2(240,80),"move")
		9:
			g.prompt = "HANG STRAIGHT!"
			for i in 3:
				g.add_piece("Hanger_Level9",Vector2(650+i*600,950),Vector2(114,114))
				var p = g.art("Wrench_Level9",467+i*600,790,366,1940,"rotate")
				p.step = 6.0
		109:
			g.background = "Background_Level9"
			g.prompt = "HANG STRAIGHT!"
			# Six progressively larger tools share the mounting rail in Ana's reference.
			for i in 6:
				var factor = (1300+i*120)/1940.0
				var x = 340+i*350
				g.add_piece("Hanger_Level9",Vector2(x,950),Vector2(114,114)*factor)
				var p = g.art("Wrench_Level9",x-183*factor,950-160*factor,366*factor,1940*factor,"rotate")
				p.step = 6.0
		10:
			g.prompt = "DRAG INTO COLOR ORDER!"
			for i in 12: g.art("Pencil%d_Level10" % (i+1),415+i*140,1230,90,2053,"reorder")
			g.interaction.setup_order(415.0,50.0)
			return
		11:
			g.prompt = "CENTER THE CAKE!"
			for r in 2:
				for c in 2:
					var center = Vector2(650+c*1200,1750+r*1500)
					g.add_piece("Plate_Level11",center,Vector2(1000,1000))
					g.add_piece("Cake_Level11",center,Vector2(700,700),"move")
			g.disturb(1)
			return
		12:
			g.prompt = "COMPLETE THE PATTERN!"
			for r in 8:
				for c in 4:
					var angle = [[0,90],[270,180]][r%2][c%2]
					g.add_piece("Tile_Level12",Vector2(312.5+c*625,312.5+r*625),Vector2(625,625),"rotate",angle)
		15:
			References.build_arch(g)
			return
		19:
			References.build_flowers(g)
			return
		21:
			g.prompt = "ALIGN THE ODD TILE!"
			# The source floor starts at y=1250 on a 250-pixel grid. The
			# exclusions follow the sink/toilet footprints in the original PNG.
			var scale_to_art = g.SIZE/Vector2(2500,5000)
			var candidates: Array[int] = []
			for r in 15:
				for c in 10:
					if (r+c)%2 != 0: continue
					if r >= 6 and r <= 9 and c >= 7: continue
					if r >= 11 and r <= 13 and c >= 3 and c <= 5: continue
					if r == 14 and c >= 2 and c <= 6: continue
					var center = Vector2(c*250+125,1250+r*250+125)*scale_to_art
					g.add_piece("Tile_Level21",center,Vector2(250,250)*scale_to_art,"move")
					if r >= 1 and r <= 8 and c >= 1 and c <= 5: candidates.append(g.pieces.size()-1)
			var p = g.pieces[candidates.pick_random()]
			p.target += Vector2(randf_range(90,110),0)
			p.pos = p.target
			p.faults = 1
			return
		22:
			g.prompt = "DRAG INTO BOOK ORDER!"
			var widths = [200,250,150,220,300,170,270]
			var x = 220.0
			for i in 7:
				var h = (1230+i*50)*0.8
				g.art("Book%d_Level22" % (i+1),x,1660-h,widths[i]*0.8,h,"reorder")
				x += widths[i]*0.8+20
			g.art("Plant_Level22",1460,3800-1256,900,1256)
			g.interaction.setup_order(220.0,20.0)
			return
		23:
			g.prompt = "DRAG INTO COLOR ORDER!"
			# Match the two rows of six silhouettes in the original tray.
			for r in 2:
				for c in 6:
					g.add_piece("Paint%d_Level23" % (r*6+c+1),Vector2(375+c*350,1060+r*1300),Vector2(300,1140),"reorder")
			g.interaction.setup_grid_order()
			return
		24:
			g.prompt = "DRAG TO SWAP BOTTLES!"
			# Each side of the fridge carries one flavor on all four shelves.
			for r in 4:
				for side in 2:
					for c in 3:
						var name = "Juice%d_Level24" % (side+1)
						var p = g.add_piece(name,Vector2(515+side*870+c*300,1390+r*730),Vector2(200,610),"exchange")
						p.correct_name = name
						p.slot = g.pieces.size()-1
			var left = randi_range(0,3)*6+randi_range(0,2)
			var right = randi_range(0,3)*6+3+randi_range(0,2)
			g.interaction.exchange_bottles(left,right)
			for p in g.pieces: p.pos = p.target
			return
		25:
			g.prompt = "CLOSE THE DRAWERS!"
			g.art("Cabinet_Top_Level25",150,1400,2200,900)
			g.art("Cabinet_Middle_Level25",150,2300,2200,650)
			g.art("Cabinet_Bottom_Level25",150,2950,2200,950)
			for r in 3:
				for c in 2:
					var p = g.add_piece("Drawer1_Level25",Vector2(725+c*1050,2025+r*650),Vector2(950,550),"close")
					p.depth = 0
			var drawers = range(3,g.pieces.size())
			drawers.shuffle()
			for i in randi_range(1,2):
				g.set_drawer_depth(g.pieces[drawers[i]],randi_range(1,2))
			return
		26:
			References.build_dessert(g)
			return
	g.disturb()
	# Tight repeated layouts move vertically to keep every hit target accessible.
	for p in g.pieces:
		if p.faults == 0: continue
		if id in [7,107]:
			p.target = p.home+Vector2(0,170)
			p.pos = p.target
