extends Node3D

const DARK = "391e23"
const WOOD = "70402e"
const HONEY = "ac6841"
const GOLD = "d69b54"
const PAGE = "ffde9c"
const WINE = "873440"
const TEAL = "276362"
const BINDINGS = [WINE, TEAL, "53405a", "764527", "966040", "384361"]
var materials := {}
var rng := RandomNumberGenerator.new()
var illustration := Node3D.new()
var press := Node3D.new()
var active_page := -1
var ink := []
var stamp: Tween
var unfold: Tween

func mesh(parent, shape, p, color, glow = false):
	var item = MeshInstance3D.new()
	item.mesh = shape
	var key = color + ("+" if glow else "")
	if not materials.has(key):
		var mat = StandardMaterial3D.new()
		mat.albedo_color = Color(color)
		mat.roughness = 0.82
		if glow:
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		materials[key] = mat
	item.material_override = materials[key]
	parent.add_child(item)
	item.position = p
	return item

func box(parent, p, size, color, glow = false):
	var shape = BoxMesh.new()
	shape.size = size
	return mesh(parent, shape, p, color, glow)

func tube(parent, p, radius, height, color, top = -1.0):
	var shape = CylinderMesh.new()
	shape.radial_segments = 16
	shape.bottom_radius = radius
	shape.top_radius = radius if top < 0 else top
	shape.height = height
	return mesh(parent, shape, p, color)

func orb(parent, p, r, color, glow = false):
	var shape = SphereMesh.new()
	shape.radial_segments = 12
	shape.rings = 6
	shape.radius = r
	shape.height = r*2
	return mesh(parent, shape, p, color, glow)

func group(parent, p):
	var node = Node3D.new()
	parent.add_child(node)
	node.position = p
	return node

var camera = Camera3D.new()
var wide: Transform3D
var clue_light = OmniLight3D.new()

func _ready():
	rng.seed = 1525
	add_child(clue_light)
	clue_light.light_energy = 0.0
	clue_light.light_color = Color("ffdaa0")
	clue_light.omni_range = 1.8
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.keep_aspect = Camera3D.KEEP_WIDTH
	camera.size = 6.65
	camera.position = Vector3(0, 2.4, 8)
	add_child(camera)
	camera.look_at(Vector3(0, 0.14, 0))
	wide = camera.transform
	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("33232a")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("ffe3d4")
	env.ambient_light_energy = 0.34
	camera.environment = env
	env.fog_enabled = true
	env.fog_light_color = Color("24132a")
	env.fog_density = .035
	env.fog_mode = Environment.FOG_MODE_DEPTH
	env.fog_depth_begin = 8.35
	env.fog_depth_end = 13.2
	var key = DirectionalLight3D.new()
	add_child(key)
	key.rotation_degrees = Vector3(-51, -29, 0)
	key.light_color = Color("ffebd2")
	key.light_energy = 0.46
	key.shadow_enabled = true
	key.directional_shadow_max_distance = 16
	key.shadow_opacity = .92
	furnish()
	for s in [-1, 1]:
		var figure = (preload("res://models/martin-luther.glb") if s < 0 else preload("res://models/erasmus-of-rotterdam.glb")).instantiate()
		figure.name = "Luther" if s < 0 else "Erasmus"
		add_child(figure)
		figure.position = Vector3(s*1.58, .131, -.12)
		figure.scale = Vector3.ONE*.947
		figure.rotation.y = -s*.26
		book(self, Vector3(s*1.58, .065, -.12), 1.05, .13, .84, WINE if s < 0 else TEAL).rotation.y = -.13*s
		candle(Vector3(s*2.45, 0, .24), .68 if s < 0 else .46)
		candle(Vector3(s*2.71, 0, -.46 if s<0 else .06), .36 if s < 0 else .82)
		var angle = -s*.085
		var half = book(self, Vector3(s*.5, .104, .16), .99, .14, 1.03, DARK)
		half.rotation.z = angle
		box(half, Vector3(0,.078,0), Vector3(.972,.016,1.014), PAGE)
		for i in 5:
			ink.append(box(half, Vector3(0,.088,.12+.073*i), Vector3(.74-i%3*.08,.003,.02), WOOD))
	box(self, Vector3(0,.213,.25), Vector3(.026,.015,1.26), WINE)
	add_child(illustration)
	illustration.position = Vector3(0,.19,0)
	print_page(0,0)

func book(parent, p, width, height, depth, cover):
	var node = group(parent,p)
	box(node,Vector3.ZERO,Vector3(width*.97,height*.8,depth*.96),"d6aa75")
	for s in [-1,1]:
		box(node,Vector3(0,s*height*.44,0),Vector3(width,height*.12,depth),cover)
	box(node,Vector3(-width*.48,0,0),Vector3(.045,height,depth),cover)
	return node

func candle(p, height):
	var holder = group(self,p)
	tube(holder,Vector3(0,.04,0),.15,.08,GOLD,.1)
	tube(holder,Vector3(0,.12,0),.06,.13,HONEY,.04)
	tube(holder,Vector3(0,.19,0),.13,.045,GOLD,.15)
	tube(holder,Vector3(0,.21+height*.5,0),.076,height,"ffdc99")
	orb(holder,Vector3(0,.285+height,0),.039,"fff6b0",true).scale.y = 2.1
	var light = OmniLight3D.new()
	holder.add_child(light)
	light.position = Vector3(0,.33+height,0)
	light.light_color = Color("ffad53")
	light.light_energy = .57
	light.omni_range = 1.51

func furnish():
	for i in 12:
		box(self,Vector3(0,-.087,i*.31-1.55),Vector3(11,.17,.305),["8a4b33","84432f","915136"][i%3])
	box(self,Vector3(0,1,-3.45),Vector3(10,6,.24),"46292a")
	for s in [-1,1]:
		for x in [1.18,2.35,3.48]:
			box(self,Vector3(s*x,1,-3.02),Vector3(.12,4,.46),DARK)
		for y in [-.23,.51,1.25,1.99]:
			box(self,Vector3(s*2.34,y,-3.02),Vector3(2.38,.09,.57),WOOD)
			box(self,Vector3(s*2.34,y,-2.73),Vector3(2.39,.025,.024),HONEY)
			for x in [1.27,2.44]:
				for i in 8:
					var h = rng.randf_range(.39,.64)
					var spine = group(self,Vector3(s*(x+i*.128),y+.05+h*.5,-3))
					box(spine,Vector3.ZERO,Vector3(.115,h,.35),BINDINGS[rng.randi_range(0,5)])
					for at in [-.36,.29]:
						box(spine,Vector3(0,h*at,.179),Vector3(.115,.018,.01),HONEY)
	# A leaded window behind the press.
	box(self,Vector3(0,1,-3.22),Vector3(2.2,3.6,.04),"395060",true)
	for i in range(-4,5):
		box(self,Vector3(.25*i,1,-3.16),Vector3(.024,3.6,.03),DARK)
		box(self,Vector3(0,.29*i+1,-3.16),Vector3(2.24,.023,.03),DARK)
	for s in [-1,1]:
		box(self,Vector3(s*.97,.86,-1.63),Vector3(.14,2.75,.27),WOOD)
		box(self,Vector3(s*.97,1.34,-1.63),Vector3(.195,.075,.3),GOLD)
	for y in [.16,1.62]:
		box(self,Vector3(0,y,-1.63),Vector3(2.24,.19,.46),WOOD)
		box(self,Vector3(0,y+.064,-1.39),Vector3(2.22,.02,.012),GOLD)
	add_child(press)
	tube(press,Vector3(0,1.55,-1.6),.105,1.62,DARK)
	for i in 11:
		tube(press,Vector3(0,.95+i*.064,-1.6),.123,.031,HONEY)
	box(press,Vector3(0,.88,-1.62),Vector3(1.53,.13,.61),WOOD)
	box(press,Vector3(0,.797,-1.62),Vector3(1.42,.045,.57),DARK)
	box(press,Vector3(.38,1.245,-1.55),Vector3(1.37,.05,.072),HONEY).rotation.z = .15
	orb(press,Vector3(1.05,1.34,-1.55),.073,GOLD)
	for i in 4:
		var volume = book(self,Vector3(-3,.072+i*.146,.23),.84,.145,.68,BINDINGS[i])
		volume.rotation.y = .14*i
		if i==3:
			box(volume,Vector3(0,.074,0),Vector3(.66,.005,.54),GOLD)
			box(volume,Vector3(0,.078,0),Vector3(.63,.005,.51),WINE)
			box(volume,Vector3(0,.082,0),Vector3(.035,.005,.36),GOLD)
			box(volume,Vector3(0,.082,-.055),Vector3(.23,.005,.032),GOLD)
	var letter = group(self,Vector3(3.65,.02,-.16))
	letter.rotation.y = -.24
	box(letter,Vector3.ZERO,Vector3(.82,.025,1.08),PAGE)
	for line in 7:
		box(letter,Vector3(-.025,.017,-.36+line*.09),Vector3(.55-.035*(line%3),.008,.013),WOOD)
	tube(letter,Vector3(.21,.037,.34),.11,.04,WINE)
	tube(letter,Vector3(.21,.061,.34),.055,.014,GOLD)
	tube(self,Vector3(2.99,.11,.21),.145,.22,"20202b",.092)
	tube(self,Vector3(2.99,.23,.21),.095,.05,GOLD)
	var quill = group(self,Vector3(2.99,.25,.21))
	quill.rotation.z = -.24
	tube(quill,Vector3(0,.52,0),.011,1.04,PAGE)
	orb(quill,Vector3(0,.69,0),.098,PAGE).scale = Vector3(1,3.75,.25)

func finish_motion():
	if unfold: unfold.kill()
	if stamp: stamp.kill()
	illustration.scale.y = 1
	press.position.y = 0

func print_page(index, marks):
	if archive and archive.visible:
		active_page = index
		tablet.text = ["VINE   /   BRANCH","TO WILL\nAND TO DO" if marks==10 else "TO  …\nAND TO DO","ADAM   /   CHRIST"][index]
		return
	if hall and hall.visible:
		active_page = index
		topic.text = ["GIVING","DRAWING","LEARNING"][index]
		return
	for i in ink.size():
		ink[i].visible = i < marks
	if active_page != index:
		active_page = index
		for child in illustration.get_children():
			child.queue_free()
		match index:
			0: apple()
			1: type_blocks()
			2: twins()
		finish_motion()
		if not $Music.reduced:
			illustration.scale.y = .02
			unfold = create_tween()
			unfold.tween_property(illustration,"scale:y",1.0,.42).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	if marks > 0 and not $Music.reduced:
		if stamp: stamp.kill()
		stamp = create_tween()
		stamp.tween_property(press,"position:y",-.43,.2)
		stamp.tween_property(press,"position:y",0.0,.25)

func apple():
	var tree = group(illustration,Vector3(.47,0,-.08))
	tube(tree,Vector3(0,.29,0),.065,.6,WOOD,.034)
	for i in range(-1,2):
		orb(tree, Vector3(.19*i,.62-abs(i)*.113,0),.226,"49744a" if i else "62884a")
	for p in [Vector3(.19,.49,.23),Vector3(.02,.66,.212),Vector3(-.28,.42,.18)]:
		orb(tree,p,.063,"e63e34")
	for i in 2:
		var person = group(illustration,Vector3(-.59+i*.38,0,.08))
		person.scale = Vector3.ONE*(.62 if i else 1.0)
		tube(person,Vector3(0,.28,0),.16,.46,TEAL if i else WINE,.079)
		orb(person,Vector3(0,.61,0),.121,"ffcb87")
		box(person,Vector3(.146,.411,.03),Vector3(.33,.067,.071),GOLD).rotation.z = .34 if i else -.45
		tube(person,Vector3(0,.694,0),.137,.07,WOOD,.074)
	orb(illustration,Vector3(.09,.087,.11),.091,"dc3625")

var proof_type: Label3D

func type_blocks():
	for s in [-1,1]:
		var piece = group(illustration,Vector3(s*.409,.283,0))
		piece.rotation.y = -.27*s
		box(piece,Vector3.ZERO,Vector3(.773,.561,.16),DARK)
		box(piece,Vector3(0,0,.084),Vector3(.728,.51,.02),WINE if s<0 else TEAL)
		var label = Label3D.new()
		if s>0: proof_type = label
		label.text = "OUGHT" if s<0 else "CAN"
		label.font_size = 72
		label.pixel_size = .0024
		label.outline_size = 0
		label.modulate = Color(PAGE)
		piece.add_child(label)
		label.position.z = .102

func twins():
	for s in [-1,1]:
		var cradle = group(illustration,Vector3(.496*s,.066,.04))
		cradle.rotation.y = -.45*s
		box(cradle,Vector3(0,.124,0),Vector3(.5,.075,.35),PAGE)
		for side in [-1,1]:
			box(cradle,Vector3(.26*side,.21,0),Vector3(.05,.427,.41),WOOD)
			box(cradle,Vector3(0,.23,.19*side),Vector3(.56,.129,.04),HONEY)
			orb(cradle,Vector3(.26*side,.436,0),.056,GOLD)
	box(illustration,Vector3(0,.53,-.12),Vector3(.5,.33,.04),PAGE)
	orb(illustration,Vector3(0,.488,-.07),.074,WINE)

var hall: Node3D
var topic: Label3D

var archive: Node3D
var tablet: Label3D

func build_archive():
	archive = group(self,Vector3.ZERO)
	var stone = "e6ae76"
	box(archive,Vector3(0,-.08,0),Vector3(9,.16,5),"a25942")
	for i in range(-9,10):
		box(archive,Vector3(i*.42,0,0),Vector3(.406,.012,1.82),"d59561" if i%2==0 else "c77f56")
	# The sea and sky sit behind the portico.
	box(archive,Vector3(0,.55,-2.2),Vector3(9,4,.12),"f7b57e",true)
	box(archive,Vector3(0,.07,-2.08),Vector3(9,.84,.12),"42878b",true)
	orb(archive,Vector3(.34,.85,-1.95),.22,"fff1b4",true)
	var boat = group(archive,Vector3(-.08,.545,-1.81))
	box(boat,Vector3.ZERO,Vector3(.46,.054,.09),DARK)
	box(boat,Vector3(0,.19,0),Vector3(.016,.38,.016),WOOD)
	for i in 12:
		var width = .018*(i+1)
		box(boat,Vector3(width*.5+.013,.35-i*.023,0),Vector3(width,.024,.014),PAGE,true)
	for j in 9:
		box(archive,Vector3(sin(j*4.0)*.53,.46-.033*j,-1.96),Vector3(.18+.1*(j%3),.012,.02),"ffcf89",true)
	for s in [-1,1]:
		box(archive,Vector3(s*2.47,1,-1.49),Vector3(3,3,.17),"a75239")
		for x in [1.12,2.22,3.19]:
			var column = group(archive,Vector3(s*x,0,-1.21))
			tube(column,Vector3(0,1,0),.155,2,stone,.124)
			for y in [.11,.21,.98,1.08]:
				tube(column,Vector3(0,y,0),.185,.074,GOLD if y==.21 or y==.98 else PAGE)
		for j in 5:
			box(archive,Vector3(s*2.7,.48+j*.24,-1.3),Vector3(.9,.028,.06),"cc7947")
		var f = (preload("res://models/augustine-of-hippo.glb") if s<0 else preload("res://models/pelagius.glb")).instantiate()
		archive.add_child(f)
		f.name = "Augustine" if s<0 else "Pelagius"
		f.position = Vector3(s*1.58,.08,-.12)
		f.rotation.y = -s*.23
		tube(archive,Vector3(s*1.58,.04,-.12),.5,.08,DARK,.49)
		var desk = group(archive,Vector3(s*2.67,0,.2))
		desk.rotation.y = -s*.28
		box(desk,Vector3(0,.22,0),Vector3(.77,.44,.55),DARK)
		box(desk,Vector3(0,.46,0),Vector3(1.04,.08,.68),WOOD)
		box(desk,Vector3(0,.415,0),Vector3(1,.02,.65),GOLD)
		var lamp = group(desk,Vector3(.37*s,.51,-.16))
		tube(lamp,Vector3(0,.085,0),.115,.18,GOLD,.06)
		tube(lamp,Vector3(0,.19,0),.06,.105,HONEY,.155)
		orb(lamp,Vector3(0,.342,0),.063,"ffed98",true).scale.y = 1.9
		if s<0:
			var codex = book(desk,Vector3(-.03,.78,.12),.5,.13,.61,WINE)
			codex.rotation.x = 1.24
			for size in [Vector3(.038,.01,.38),Vector3(.24,.01,.04)]:
				box(codex,Vector3(0,.069,-.05),size,GOLD)
		else:
			for i in 3:
				var roll = group(desk,Vector3(.16*i-.23,.515,.06))
				roll.rotation.z = -.21+i*.2
				var h = .52+.21*(i%2)
				tube(roll,Vector3(0,h*.5,0),.072,h,PAGE)
				tube(roll,Vector3(0,h,.0),.045,.006,WOOD)
				tube(roll,Vector3(0,h*.45,0),.076,.067,WINE)
	for i in 19:
		var a = PI*(i+.5)/19
		var arch = group(archive,Vector3(cos(a)*1.1,.55+sin(a)*1.1,-1.18))
		arch.rotation.z = a
		box(arch,Vector3.ZERO,Vector3(.33,.19,.31),stone if i%2 else PAGE)
		box(arch,Vector3(-.145,0,.16),Vector3(.05,.18,.021),GOLD)
	box(archive,Vector3(-.59,1.28,-.71),Vector3(.68,.025,.025),"47643c").rotation.z = -.14
	box(archive,Vector3(-.5,1.2,-.62),Vector3(.025,.18,.21),"47643c")
	for i in 7:
		var leaf = orb(archive,Vector3(-.77+i*.096,1.26+.086*sin(i*.8),-.66),.066,"406b43")
		leaf.scale = Vector3(.71,1.65,.7)
		leaf.rotation.z = i*.79
	for i in 7:
		orb(archive,Vector3(-.5,1.0,-.54) if i==6 else Vector3(-.56+.069*(i%3),1.15-.075*floor(i/3.0),-.54),.051,"673652")
	box(archive,Vector3(0,.28,.12),Vector3(1.54,.56,.44),DARK)
	var wax = group(archive,Vector3(0,.53,.36))
	wax.rotation.x = -.2
	box(wax,Vector3.ZERO,Vector3(1.62,.67,.13),HONEY)
	box(wax,Vector3(0,0,.07),Vector3(1.51,.565,.02),"452831")
	for x in [-.71,.71]:
		for y in [-.235,.235]: orb(wax,Vector3(x,y,.09),.021,GOLD)
	tablet = Label3D.new()
	wax.add_child(tablet)
	tablet.position.z = .095
	tablet.font_size = 58
	tablet.pixel_size = .0027
	tablet.modulate = Color(PAGE)
	tablet.outline_size = 0


func select_room(index):
	if index==1 and not hall: build_hall()
	if index==2 and not archive: build_archive()
	var room = [null,hall,archive][index]
	for child in get_children():
		if child is Node3D and child not in [camera,clue_light] and not child is DirectionalLight3D:
			child.visible = child==room if child in [hall,archive] else index==0
	active_page = -1
	print_page(0,0)

func build_hall():
	hall = group(self,Vector3.ZERO)
	box(hall,Vector3(0,-.08,0),Vector3(8,.16,5),"39303c")
	box(hall,Vector3(0,1,-2),Vector3(8,5,.12),"12273e")
	for i in range(-18,19):
		box(hall,Vector3(i*.195,1,-1.88),Vector3(.113,4,.09),"243e55" if abs(i)<12 else "734338")
	for s in [-1,1]:
		for x in [.89,2.35,3.1]:
			box(hall,Vector3(s*x,1,-1.8),Vector3(.018,4,.05),GOLD,true)
		var figure = (preload("res://models/james-white.glb") if s<0 else preload("res://models/leighton-flowers.glb")).instantiate()
		hall.add_child(figure)
		figure.name = "White" if s<0 else "Flowers"
		figure.position = Vector3(s*1.58,.08,-.12)
		figure.rotation.y = -s*.18
		var stand = group(hall,Vector3(s*1.58,0,.34))
		stand.rotation.y = -s*.16
		box(stand,Vector3(0,.46,0),Vector3(.86,.92,.37),"60333a")
		box(stand,Vector3(0,.54,.2),Vector3(.78,.69,.05),WINE if s<0 else TEAL)
		for x in [-.37,.37]:
			box(stand,Vector3(x,.54,.24),Vector3(.012,.65,.01),GOLD,true)
		box(stand,Vector3(0,.95,0),Vector3(1.02,.08,.52),"8c5744")
		box(stand,Vector3(0,.9,0),Vector3(.98,.023,.46),GOLD)
		tube(stand,Vector3(s*.33,1.11,-.01),.012,.29,"151526")
		orb(stand,Vector3(s*.33,1.27,-.01),.045,"1c1922")
		book(stand,Vector3(0,1.005,0),.33,.045,.23,DARK)
	box(hall,Vector3(0,.91,-1.77),Vector3(1.67,1.58,.13),"102438")
	for y in [.3,1.52]:
		box(hall,Vector3(0,y,-1.695),Vector3(1.28,.012,.012),GOLD,true)
	for i in 3:
		var label = Label3D.new()
		hall.add_child(label)
		label.text = ["HOUSTON    /    2024","JOHN  6",""][i]
		label.position = Vector3(0,1.32-i*.39,-1.66)
		label.font_size = [38,92,47][i]
		label.pixel_size = .0033
		label.outline_size = 0
		label.modulate = Color(PAGE if i==1 else GOLD)
		topic = label

func clue_positions():
	if archive and archive.visible: return [Vector2(151,379),Vector2(720,299),Vector2(1289,379)]
	if not hall or not hall.visible: return [Vector2(169,367),Vector2(720,270),Vector2(1271,367)]
	return [Vector2(378,372),Vector2(720,337),Vector2(1062,372)]

func frame_clue(index):
	# Use a fixed cut so the projection stays aligned with the inspection markers.
	var modern = hall and hall.visible
	camera.transform = wide
	camera.size = 6.65
	clue_light.light_energy = 0
	if not modern and not (archive and archive.visible):
		$Luther.visible = index<0
		$Erasmus.visible = index<0
	if index<0: return
	if archive and archive.visible:
		var point = Vector3((index-1)*2.67,.53 if index==1 else .81,.36)
		camera.size = 3.35 if index==1 else 2.68
		camera.position = point+camera.basis.z*8-camera.basis.y*camera.size*.13
		clue_light.position = point+Vector3(0,.34,.53)
		clue_light.light_energy = .65
		return
	var x = (index-1)*(1.58 if modern else 2.56)
	if modern:
		camera.size = 4.45
		camera.position = Vector3(x,3.0,8)
	else:
		camera.size = 4.1
		camera.rotation_degrees.x = -36
		camera.position = Vector3(x,.53,.1)+camera.basis.z*8-camera.basis.y*.53
	clue_light.light_energy = 1.2 if modern else .45
	clue_light.position = Vector3(x,1.22,-.85 if modern and index==1 else .86)

func portrait(side,menu=false):
	camera.rotation_degrees = Vector3(-6,0,0)
	camera.size = 1.30 if menu else 1.94
	var eye = Vector3(1.58*side,1.53,-.12)
	var offset = Vector3(.25,-.075,0) if menu else Vector3(-side*.236,-.145,0)
	camera.position = eye+camera.basis.z*8+camera.basis*offset*camera.size
	clue_light.position = eye+Vector3(-side*.43,.26,.54)
	clue_light.light_energy = .32
