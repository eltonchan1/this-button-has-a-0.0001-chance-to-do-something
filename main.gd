extends Node2D

@onready var button: TextureButton = $TextureButton
@onready var video: VideoStreamPlayer = $VideoStreamPlayer
@onready var label: Label = $Label

func _ready() -> void:
	button.pressed.connect(_on_button_pressed)
	video.visible = false
	video.finished.connect(_on_video_finished)

func _on_button_pressed() -> void:
	if randf() < 0.000001:
		_on_jackpot()
	else:
		label.text = "nothing"

func _on_jackpot() -> void:
	video.visible = true
	video.play()

func _on_video_finished() -> void:
	video.visible = false
	get_tree().quit()
