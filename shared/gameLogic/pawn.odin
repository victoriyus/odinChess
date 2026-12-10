package gameLogic

import "../gameObjects"
import "../globals"

getPawnMoves :: proc(piece: gameObjects.Piece) {

	moves: [dynamic][2]int
	rowOffset: int

	if piece.team == globals.teamID.white {

		rowOffset = -1

	} else {

		rowOffset = 1

	}

	for col := piece.tile[1] - 1; col < piece.tile[1] + 2; col += 2 {

		row := piece.tile[0] + rowOffset

		if inBounds(row, col) {

			if gameObjects.board.tiles[row][col] != nil {

				if !isSameTeam(piece, row, col) {

					append(&moves, {row, col})

				}

			}

		}

	}

	if gameObjects.board.tiles[piece.tile[0] + rowOffset][piece.tile[1]] == nil {

		append(&moves, {piece.tile[0] + rowOffset, piece.tile[1]})

	}

	// en passant
	//@TODO

}
