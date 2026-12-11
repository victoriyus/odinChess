package gameLogic

import "../gameObjects"


getKnightMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int

	for direction in knightDirections {

		currentRow := piece.tile[0] + direction[0]
		currentCol := piece.tile[1] + direction[1]

		if inBounds(currentRow, currentCol) {

			if gameObjects.board.tiles[currentRow][currentCol] != nil {

				if !isSameTeam(piece, currentRow, currentCol) {

					append(&moves, {currentRow, currentCol})

				}

			} else {

				append(&moves, {currentRow, currentCol})

			}

		}

	}

	return moves

}
