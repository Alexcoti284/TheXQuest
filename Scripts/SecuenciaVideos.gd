extends Node
# Reproduce los vídeos de la intro. Espacio salta al último y, si se repite, va al menú.

var video_paths = [
	"res://Assets/VideosIntro/Intro1.ogv",
	"res://Assets/VideosIntro/Intro2.ogv",
	"res://Assets/VideosIntro/Intro3.ogv",
	"res://Assets/VideosIntro/Intro4.ogv"
]

@onready var video_player: VideoStreamPlayer = $Video
var current_video_index = 0


func _ready():
	# La versión web no incluye los vídeos (pesan demasiado)
	if OS.has_feature("web"):
		_go_to_menu.call_deferred()
		return
	AudioPlayer.musica_intro()
	video_player.finished.connect(siguiente_video)
	play_video(0)


func play_video(index: int):
	current_video_index = index
	video_player.stream = load(video_paths[index])
	video_player.play()


func siguiente_video():
	if current_video_index + 1 < video_paths.size():
		play_video(current_video_index + 1)
	else:
		_go_to_menu()


func _unhandled_input(event):
	if event.is_action_pressed("ui_accept"):
		AudioPlayer.sonido_menu("aceptar")
		var ultimo = video_paths.size() - 1
		if current_video_index < ultimo:
			play_video(ultimo)
		else:
			_go_to_menu()
	elif event.is_action_pressed("ui_cancel"):
		AudioPlayer.sonido_menu("aceptar")
		_go_to_menu()


func _go_to_menu():
	get_tree().change_scene_to_file("res://Escenas/Menu/MenuInicio.tscn")
