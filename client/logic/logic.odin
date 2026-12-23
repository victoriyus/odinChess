package logic

import "../../shared/gameLogic"
import "../../shared/gameObjects"
import "../net"

move :: proc(piece: ^gameObjects.Piece, targetTile: [2]int) -> bool {

	initialTile := piece.tile

	if gameLogic.move(piece, targetTile) {

		net.sendMove(initialTile, targetTile)

		return true

	}

	return false

}
