package gameLogic

import "../gameObjects"

@(private)
getKingMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int
	sameTeam: bool

	for row in piece.tile[0] - 1 ..< piece.tile[0] + 2 {

		for col in piece.tile[1] - 1 ..< piece.tile[1] + 2 {

			sameTeam = false

			if inBounds(row, col) {

				if gameObjects.board.tiles[row][col] != nil {

					sameTeam = isSameTeam(piece, row, col)

				}

				if !sameTeam && !isDangerousTile() && !isPinned() {

					append(&moves, {row, col})

				}

			}


		}

	}

	return moves

}
