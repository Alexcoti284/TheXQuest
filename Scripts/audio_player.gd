extends AudioStreamPlayer
# Autoload "AudioPlayer": música (bus "Musica") y efectos (bus "SFX").

const forest_music = preload("res://Assets/Musica/SubaruPlea_ForestTheme.ogg")
const battle_music = preload("res://Assets/Musica/battleMusic.ogg")

const SONIDOS = {
	"golpe": preload("res://Assets/Sonidos/golpe.wav"),
	"dano": preload("res://Assets/Sonidos/dano.wav"),
	"curar": preload("res://Assets/Sonidos/curar.wav"),
	"nivel": preload("res://Assets/Sonidos/nivel.wav"),
	"huir": preload("res://Assets/Sonidos/huir.wav"),
}

var efectos = AudioStreamPlayer.new()


func _ready():
	efectos.bus = "SFX"
	efectos.max_polyphony = 4
	add_child(efectos)


func _play_music(music: AudioStream):
	if stream == music and playing:
		return
	stream = music
	play()


func musica_bosque():
	_play_music(forest_music)


func musica_combate():
	_play_music(battle_music)


func sonido(nombre: String):
	efectos.stream = SONIDOS[nombre]
	efectos.play()
