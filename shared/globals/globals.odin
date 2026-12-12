package globals

window_width: f32 = 640
window_height: f32 = 480

teamID :: enum {
	white,
	black,
}

selectedTile: [2]int
isSelectedTile := false

mouseDown := false
