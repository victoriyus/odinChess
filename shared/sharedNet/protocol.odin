package sharedNet

PROTOCOL :: enum u8 {
	response,
	requestTeam,
	move,
	forfeit,
}

RESPONSES :: enum u8 {
	team,
	validMove,
}

requestSize: [PROTOCOL]u8 = {
	.response    = 0,
	.requestTeam = 1,
	.move        = 5,
	.forfeit     = 1,
}
responseSize: [RESPONSES]u8 = {
	.team      = 2,
	.validMove = 2,
}
