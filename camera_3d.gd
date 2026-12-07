extends Camera3D


const CAMERA_POSITIONS:Array[Vector3] = [Vector3(-0.4,1.1,3.7), Vector3(-1.2,0.9,0.9), Vector3(2.3,0.8,2.8)]
const CAMERA_ROTATIONS:Array[Vector3] = [Vector3(-15,-45,0), Vector3(-15.0,-60.0,0), Vector3(-10,-124,12)]

func _ready() -> void:
	position = CAMERA_POSITIONS[0]
	rotation_degrees = CAMERA_ROTATIONS[0]

func camera_to_main() -> void:
	var tween1: Tween = create_tween()
	tween1.set_trans(Tween.TRANS_EXPO)
	tween1.tween_property(self, "position",CAMERA_POSITIONS[0], 0.5)
	var tween2: Tween = create_tween()
	tween2.set_trans(Tween.TRANS_EXPO)
	tween2.tween_property(self, "rotation_degrees",CAMERA_ROTATIONS[0], 0.5)
	tween2.tween_property(%UI/Buttons/MainButtons, "visible",true, 0)
	%UI/Buttons/BallButtons.visible = false
	%UI/Buttons/GramophoneButtons.visible = false
	var tween3: Tween = create_tween()
	tween3.set_trans(Tween.TRANS_EXPO)
	tween3.tween_property(%UI/ChooseBall, "position" , Vector2(-350,100), 0.5)
	var tween4: Tween = create_tween()
	tween4.set_trans(Tween.TRANS_EXPO)
	tween4.tween_property(%UI/MusicPlayer, "position" , Vector2(1160,135), 0.5)
	var tween5: Tween = create_tween()
	tween5.set_trans(Tween.TRANS_CUBIC)
	tween5.tween_property(%UI/BallinTimeLabel, "position", Vector2(400,32), 0.5)
	
func camera_to_ball() -> void:
	var tween1: Tween = create_tween()
	tween1.set_trans(Tween.TRANS_EXPO)
	tween1.tween_property(self, "position",CAMERA_POSITIONS[1], 0.5)
	var tween2: Tween = create_tween()
	tween2.set_trans(Tween.TRANS_EXPO)
	tween2.tween_property(self, "rotation_degrees",CAMERA_ROTATIONS[1], 0.5)
	%UI/Buttons/MainButtons.visible = false
	tween2.tween_property(%UI/Buttons/BallButtons, "visible",true, 0)
	%UI/Buttons/GramophoneButtons.visible = false
	var tween3: Tween = create_tween()
	tween3.set_trans(Tween.TRANS_EXPO)
	tween3.tween_property(%UI/ChooseBall, "position" , Vector2(0,100), 0.5)
	var tween4: Tween = create_tween()
	tween4.set_trans(Tween.TRANS_CUBIC)
	tween4.tween_property(%UI/BallinTimeLabel, "position", Vector2(400,-72), 0.5)
	
func camera_to_gramophone() -> void:
	var tween1: Tween = create_tween()
	tween1.set_trans(Tween.TRANS_EXPO)
	tween1.tween_property(self, "position",CAMERA_POSITIONS[2], 0.5)
	var tween2: Tween = create_tween()
	tween2.set_trans(Tween.TRANS_EXPO)
	tween2.tween_property(self, "rotation_degrees",CAMERA_ROTATIONS[2], 0.5)
	%UI/Buttons/MainButtons.visible = false
	%UI/Buttons/BallButtons.visible = false
	tween2.tween_property(%UI/Buttons/GramophoneButtons, "visible",true, 0)
	
	var tween3: Tween = create_tween()
	tween3.set_trans(Tween.TRANS_EXPO)
	tween3.tween_property(%UI/MusicPlayer, "position" , Vector2(650,135), 0.5)
	var tween4: Tween = create_tween()
	tween4.set_trans(Tween.TRANS_CUBIC)
	tween4.tween_property(%UI/BallinTimeLabel, "position", Vector2(400,-72), 0.5)
	
