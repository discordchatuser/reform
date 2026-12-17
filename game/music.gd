extends AudioStreamPlayer

const TRACKS = {
	"A Mighty Fortress Is Our God": preload("fortress.ogg"),
	"Amazing Grace": preload("grace.ogg"),
	"Blessed Assurance": preload("assurance.ogg"),
	"Are You Washed in the Blood?": preload("washed.ogg"),
	"Come Thou Fount of Every Blessing": preload("fount.ogg"),
	"Holy, Holy, Holy": preload("holy.ogg")
}

const INQUIRY = preload("inquiry.ogg")
const DISCOVERY = preload("discovery.ogg")
const RESOLUTION = preload("resolution.ogg")
var score = AudioStreamPlayer.new()
var fade: Tween
var gain := 0.0
var blend := 0.0

var reduced := false
var settings_path = "user://music.cfg"
var panel = PopupPanel.new()
var level = HSlider.new()
var mute = CheckButton.new()
var title = Label.new()
var songs = ButtonGroup.new()

func _ready():
	add_child(score)
	score.finished.connect(restore)
	var config = ConfigFile.new()
	config.load(settings_path)
	reduced = config.get_value("display","reduced",false)==true
	var selected = config.get_value("music","track",TRACKS.keys()[0])
	if not TRACKS.has(selected): selected = TRACKS.keys()[0]
	level.value = clampf(float(str(config.get_value("music","level",56))),0,100)
	mute.button_pressed = config.get_value("music","muted",false)==true
	add_child(panel)
	var ui = get_node("../Debate")
	var style = ui.style(ui.INK,ui.GOLD,2)
	style.set_content_margin_all(24)
	panel.add_theme_stylebox_override("panel",style)
	var list = VBoxContainer.new()
	list.add_theme_constant_override("separation",10)
	panel.add_child(list)
	var row = HBoxContainer.new()
	list.add_child(row)
	title.add_theme_color_override("font_color",ui.CREAM)
	title.add_theme_font_size_override("font_size",23)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(title)
	mute.text = "Mute"
	row.add_child(mute)
	level.custom_minimum_size = Vector2(420,34)
	level.step = 1
	list.add_child(level)
	for name in TRACKS:
		var song = Button.new()
		song.text = name
		song.button_group = songs
		song.toggle_mode = true
		song.custom_minimum_size.y = 42
		song.add_theme_font_size_override("font_size",18)
		song.add_theme_stylebox_override("normal",ui.style(Color("523740"),ui.MUTED,1))
		song.add_theme_stylebox_override("pressed",ui.style(ui.RED,ui.GOLD,2))
		list.add_child(song)
		song.button_pressed = name==selected
	var done = Button.new()
	done.text = "Done"
	done.custom_minimum_size.y = 38
	list.add_child(done)
	done.pressed.connect(panel.hide)
	update_music(false)
	level.value_changed.connect(func(_v): update_music())
	mute.toggled.connect(func(_v): update_music())
	songs.pressed.connect(func(_song): update_music())

func open():
	restore()
	panel.popup_centered()
	level.grab_focus()

func update_music(save=true):
	var name = songs.get_pressed_button().text
	title.text = "Music    ·    %d%%"%level.value
	gain = 0.0 if mute.button_pressed else (level.value/100.0)**2
	mix_score(blend)
	for child in get_children():
		if child is AudioStreamPlayer and child!=score: child.volume_linear = gain
	if stream!=TRACKS[name]:
		stream = TRACKS[name]
		play()
	if save:
		var config = ConfigFile.new()
		config.set_value("display","reduced",reduced)
		config.set_value("music","track",name)
		config.set_value("music","level",level.value)
		config.set_value("music","muted",mute.button_pressed)
		if config.save(settings_path)!=OK:
			title.text = "Music settings could not be saved"

func mix_score(amount):
	blend = amount
	volume_linear = gain*(1.0-amount)
	score.volume_linear = gain*amount*(1.0 if score.stream==INQUIRY else .78)

func restore():
	if not score.stream: return
	if fade: fade.kill()
	score.stop()
	score.stream = null
	fade = create_tween()
	fade.tween_method(mix_score,blend,0.0,.28)

func cue(track):
	if score.stream==track and score.playing: return
	if fade: fade.kill()
	score.stream = track
	# The attack on the discovery chord coincides with the moving exhibit.
	if track==INQUIRY:
		fade = create_tween()
		fade.tween_method(mix_score,blend,1.0,.23)
	else: mix_score(1.0)
	score.play()

func accent():
	if gain<=0: return
	var sound = AudioStreamPlayer.new()
	sound.stream = preload("folio.wav")
	sound.volume_linear = gain
	add_child(sound)
	sound.finished.connect(sound.queue_free)
	sound.play()
