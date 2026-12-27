package gameLogic

import "../gameObjects"
import "../globals"

getPawnMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int
	rowOffset: int

	if piece.team == globals.teamID.white {

		rowOffset = -1

	} else {

		rowOffset = 1

	}

	row: int
	col: int

	if (!piece.hasMoved) {


		row = piece.tile[0] + rowOffset * 2
		col = piece.tile[1]

		if gameObjects.board.tiles[row][col] == nil &&
		   gameObjects.board.tiles[row - rowOffset][col] == nil {

			if inBounds(row, col) {
				append(&moves, {row, col})
			}

		}

	}

	// forward left && forward right
	for col := piece.tile[1] - 1; col < piece.tile[1] + 2; col += 2 {

		row = piece.tile[0] + rowOffset

		if inBounds(row, col) {

			if gameObjects.board.tiles[row][col] != nil {

				if !isSameTeam(piece, row, col) {

					append(&moves, {row, col})

				}

			}

		}

	}

	// forward 1
	row = piece.tile[0] + rowOffset
	col = piece.tile[1]
	if gameObjects.board.tiles[row][col] == nil {

		if inBounds(row, col) {
			append(&moves, {row, col})
		}

	}

	// en passant
	//@TODO

	return moves

}
