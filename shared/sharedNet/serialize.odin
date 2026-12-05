package networking

import "../gameObjects"

serialize_move :: proc(
	piece: gameObjects.pieceIDs,
	initialRowCol: [2]u8,
	finalRowCol: [2]u8,
) -> [6]u8 {

	dataBuffer: [6]u8

	dataBuffer[0] = u8(PROTOCOL.move)
	dataBuffer[1] = u8(piece)
	dataBuffer[2] = initialRowCol[0]
	dataBuffer[3] = initialRowCol[1]
	dataBuffer[4] = finalRowCol[0]
	dataBuffer[5] = finalRowCol[1]

	return dataBuffer

}

deserialize_move :: proc(dataBuffer: ^[5]u8) -> (gameObjects.pieceIDs, [2]u8, [2]u8) {

	return cast(gameObjects.pieceIDs)dataBuffer[0], {dataBuffer[1], dataBuffer[2]}, {dataBuffer[3], dataBuffer[4]}

}
