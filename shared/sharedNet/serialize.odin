package sharedNet

import "../gameObjects"

serialize_move :: proc(initialRowCol: [2]int, finalRowCol: [2]int) -> [5]u8 {

	dataBuffer: [5]u8

	dataBuffer[0] = u8(PROTOCOL.move)
	dataBuffer[1] = u8(initialRowCol[0])
	dataBuffer[2] = u8(initialRowCol[1])
	dataBuffer[3] = u8(finalRowCol[0])
	dataBuffer[4] = u8(finalRowCol[1])

	return dataBuffer

}

deserialize_move :: proc(dataBuffer: ^[]u8) -> ([2]int, [2]int) {

	return {int(dataBuffer[1]), int(dataBuffer[2])}, {int(dataBuffer[3]), int(dataBuffer[4])}

}
