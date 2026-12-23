package gameLogic

import "../gameObjects"
import "../globals"
import "core:fmt"

@(private)
getKingMoves :: proc(
	piece: gameObjects.Piece,
	dangerousTilesCheck: bool = false,
) -> [dynamic][2]int {

	moves: [dynamic][2]int
	sameTeam: bool

	// Regular movement
	for row in piece.tile[0] - 1 ..< piece.tile[0] + 2 {

		for col in piece.tile[1] - 1 ..< piece.tile[1] + 2 {

			sameTeam = false

			if inBounds(row, col) {

				if dangerousTilesCheck {

					append(&moves, {row, col})

				} else {

					if gameObjects.board.tiles[row][col] != nil {

						sameTeam = isSameTeam(piece, row, col)
					}

					if !sameTeam && !isDangerousTile(piece.team, row, col) {

						append(&moves, {row, col})
						//fmt.println("appended", row, col)
					} /*else {


						fmt.println(
							"can't move king to tile:",
							row,
							col,
							"sameTeam:",
							sameTeam,
							"dangerous tile:",
							isDangerousTile(piece.team, row, col),
						)


					}*/
				}


			}


		}

	}

	// Castling
	if !piece.hasMoved && !dangerousTilesCheck {

		row: int
		safe := true
		empty := true

		if piece.team == globals.teamID.white {

			row = 7

		} else {

			row = 0

		}

		// Far rook

		// check if empty && safe
		for col in 2 ..< 4 {

			if !isSafe(piece.team, row, col) {

				safe = false

			}

			if !isEmpty(row, col) {

				empty = false

			}

			if !safe || !empty {

				break

			}


		}

		// check if empty only
		if !isEmpty(row, 1) {

			empty = false

		}

		if !isSafe(piece.team, row, 4) {

			safe = false

		}

		rookPosition: [2]int = {row, 0}
		newKingPosition: [2]int = {row, 2}
		if rookHasNotMoved(rookPosition) && safe && empty {

			append(&moves, newKingPosition)

		} /*else {

			fmt.println("safe:", safe, "empty:", empty)

		}
		*/

		empty = true
		safe = true

		// Close rook

		// check if empty && safe
		for col in 5 ..< 7 {

			if !isSafe(piece.team, row, col) {

				safe = false

			}

			if !isEmpty(row, col) {

				empty = false

			}

			if !safe || !empty {

				break

			}

		}

		if !isSafe(piece.team, row, 4) {

			safe = false

		}

		rookPosition = {row, 7}
		newKingPosition = {row, 6}
		if rookHasNotMoved(rookPosition) && safe && empty {

			append(&moves, newKingPosition)

		}

	}
	return moves

}

@(private = "file")
rookHasNotMoved :: proc(rookPosition: [2]int) -> bool {

	rook := gameObjects.board.tiles[rookPosition[0]][rookPosition[1]]

	if rook != nil {

		if rook.ID == gameObjects.pieceIDs.rook && !rook.hasMoved {

			return true

		}

	}

	return false
}

@(private = "file")
isEmptyAndSafe :: proc(team: globals.teamID, row: int, col: int) -> bool {

	if !isEmpty(row, col) {

		return false

	}

	if isDangerousTile(team, row, col) {

		return false

	}

	return true

}

@(private = "file")
isSafe :: proc(team: globals.teamID, row: int, col: int) -> bool {

	if isDangerousTile(team, row, col) {

		return false

	}

	return true

}

@(private = "file")
isEmpty :: proc(row: int, col: int) -> bool {

	if gameObjects.board.tiles[row][col] == nil {

		return true

	}

	return false

}
