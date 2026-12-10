package globals

window_width: i32 = 640
window_height: i32 = 480

teamID :: enum {
	white,
	black,
}

selectedTile: [2]int
isSelectedTile := false

mouseDown := false
