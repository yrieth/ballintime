extends Node3D

const PLAYING_CAMERA_POSITION: Vector3 = Vector3(36.5, 3.5, 0)
const PLAYING_CAMERA_ROTATION: Vector3 = Vector3(-30, 90, 0)
const PLAYING_CAMERA_FOV: float = 90
const IDLE_CAMERA_FOV: float = 75
const PLAYER_INITIAL_POSITION: Vector3 = Vector3(0,0.5,0)
var best_score: int
@onready var playing: bool = false


func _ready() -> void:

	set_up_config()
	$BestScore.text = "Best score: " + str(best_score)
	


func start_game() -> void:
	playing = true
	%Stage.visible = true
	%PlayerBall.freeze=false
	switch_camera_game_mode()
	
	
func end_game() -> void:
	playing = false
	%UI/DeathScreen.visible = false
	%PlayerBall.freeze=true
	%PlayerBall.linear_velocity = Vector3.ZERO
	var tween: Tween = create_tween()
	tween.tween_property(%PlayerBall, "position", PLAYER_INITIAL_POSITION, 0.1)
	tween.tween_property(%Stage/Floor, "position", Vector3(-35,0,0), 0)
	tween.tween_property(%Stage, "visible", false, 0)
	switch_camera_game_mode()
	%Stage.reset()
	
func switch_camera_game_mode() -> void:
	if playing:
		%TheCamera.reparent(%Stage/Floor)
		var tween1: Tween = create_tween()
		tween1.set_trans(Tween.TRANS_CUBIC)
		var tween2: Tween = create_tween()
		tween2.set_trans(Tween.TRANS_CUBIC)
		tween1.tween_property(%TheCamera, "position", PLAYING_CAMERA_POSITION, 1.5)
		tween1.tween_property(%TheCamera, "fov", PLAYING_CAMERA_FOV, 1)
		tween2.tween_property(%TheCamera, "rotation_degrees", PLAYING_CAMERA_ROTATION, 1.5)
		tween2.tween_property($Backgrounds, "visible", false, 0)
		var tween3: Tween = create_tween()
		tween3.set_trans(Tween.TRANS_CUBIC)
		tween3.tween_property(%UI/BallinTimeLabel, "position", Vector2(400,-72), 1.5)
		%UI/Buttons.visible = false
	elif !playing:
		%TheCamera.reparent($".")
		var tween1: Tween = create_tween()
		tween1.set_trans(Tween.TRANS_EXPO)
		var tween2: Tween = create_tween()
		tween2.set_trans(Tween.TRANS_EXPO)
		tween1.tween_property(%TheCamera, "position", %TheCamera.CAMERA_POSITIONS[0], 1.5)
		tween1.tween_property(%TheCamera, "fov", IDLE_CAMERA_FOV, 1)
		tween2.tween_property($Backgrounds, "visible", true, 0)
		tween2.tween_property(%TheCamera, "rotation_degrees", %TheCamera.CAMERA_ROTATIONS[0], 1.5)
		tween2.tween_property(%UI/Buttons, "visible", true, 0)
		var tween3: Tween = create_tween()
		tween3.set_trans(Tween.TRANS_CUBIC)
		tween3.tween_property(%UI/BallinTimeLabel, "position", Vector2(400,32), 1.5)

func _on_metallic_slider_value_changed(value: float) -> void:
	%PlayerBall/MeshInstance3D.mesh.material.metallic = value


func _on_roughness_slider_value_changed(value: float) -> void:
	%PlayerBall/MeshInstance3D.mesh.material.roughness = value
	

func _on_albedo_picker_color_changed(color: Color) -> void:
	%PlayerBall/MeshInstance3D.mesh.material.albedo_color = color

func save_game() -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value("Records", "Best_score", best_score)
	config.set_value("Settings", "Metallic", %PlayerBall/MeshInstance3D.mesh.material.metallic)
	config.set_value("Settings", "Roughness", %PlayerBall/MeshInstance3D.mesh.material.roughness)
	config.set_value("Settings", "Albedo", %PlayerBall/MeshInstance3D.mesh.material.albedo_color)
	config.set_value("Settings", "Selected_song", %UI/MusicPlayer/SongList.get_selected_items()[0])
	config.set_value("Settings", "Volume", $AudioStreamPlayer.volume_db)
	
	config.save("user://config.cfg")
	
func set_up_config() -> void:
	var config = ConfigFile.new()
	var err = config.load("user://config.cfg")
	if err != OK:
		best_score = 0
		%UI/MusicPlayer/SongList.select(0)
		load_song(0)
		$AudioStreamPlayer.volume_db = -5
		return
	best_score = config.get_value("Records", "Best_score")
	%UI/ChooseBall/VBoxContainer/MetallicSlider.value = config.get_value("Settings", "Metallic")
	%PlayerBall/MeshInstance3D.mesh.material.metallic = %UI/ChooseBall/VBoxContainer/MetallicSlider.value
	%UI/ChooseBall/VBoxContainer/RoughnessSlider.value = config.get_value("Settings", "Roughness")
	%PlayerBall/MeshInstance3D.mesh.material.roughness = %UI/ChooseBall/VBoxContainer/RoughnessSlider.value
	%UI/ChooseBall/VBoxContainer/AlbedoPicker.color = config.get_value("Settings", "Albedo")
	%PlayerBall/MeshInstance3D.mesh.material.albedo_color = %UI/ChooseBall/VBoxContainer/AlbedoPicker.color
	%UI/MusicPlayer/SongList.select(config.get_value("Settings", "Selected_song"))
	load_song(config.get_value("Settings", "Selected_song"))
	$AudioStreamPlayer.volume_db = config.get_value("Settings", "Volume")


func _on_return_mouse_entered() -> void:
	%UI/DeathScreen/Return.self_modulate = Color(1,0.7,0)


func _on_return_mouse_exited() -> void:
	%UI/DeathScreen/Return.self_modulate = Color(1,1,1)
	
func show_death_screen() -> void:
	%UI/DeathScreen.visible = true
	var tween: Tween = create_tween()
	var score = ceil(%Stage.distance_factor*10)
	if score > best_score:
		best_score = score
		$BestScore.text = "Best score: " + str(best_score)
		save_game()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_method(set_numerical_text, 0, score, 2.0)
	
func set_numerical_text(number: int):
	%UI/DeathScreen/Score.text = str(number)
	
func load_song(which_song: int) -> void:
	var file_to_load: String
	if which_song == 0:
		file_to_load = "res://Crooked World-Odd Behavior.mp3"
	elif which_song == 1:
		file_to_load = "res://Portal Radio Tune_320k.mp3"
	elif which_song == 2:
		file_to_load = "res://IWBTB Soundtrack - 34 - The Tower_320k.mp3"
	$AudioStreamPlayer.stream = AudioStreamMP3.load_from_file(file_to_load)
	$AudioStreamPlayer.stream.loop = true
	$AudioStreamPlayer.play()
	print(file_to_load)
	


func _on_volume_slider_value_changed(value: float) -> void:
	$AudioStreamPlayer.volume_db = value
