package logic

import "../../shared/gameLogic"
import "../../shared/gameObjects"
import "../clientGlobals"
import "../net"
import "core:slice"

move :: proc(piece: ^gameObjects.Piece, targetTile: [2]int) -> bool {

	initialTile := piece.tile

	if gameLogic.move(piece, targetTile) {

		net.sendMove(initialTile, targetTile)

		gameLogic.swapTurns()

		return true

	}

	return false

}
