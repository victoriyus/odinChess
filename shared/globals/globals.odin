package globals

window_width: f32 = 640
window_height: f32 = 480

teamID :: enum {
	white,
	black,
}

teamAsByte := [teamID]u8 {
	.white = 0,
	.black = 1,
}

selectedTile: [2]int
isSelectedTile := false

mouseDown := false
