package gameLogic

import "../gameObjects"
import "../globals"
import "core:fmt"

turn := globals.teamID.white

@(private)
directionNames :: enum {
	up,
	down,
	left,
	right,
	upLeft,
	upRight,
	downLeft,
	downRight,
}

@(private)
directions := [directionNames][2]int {
	.up        = {-1, 0},
	.down      = {1, 0},
	.left      = {0, -1},
	.right     = {0, 1},
	.upLeft    = {-1, -1},
	.upRight   = {-1, 1},
	.downLeft  = {1, -1},
	.downRight = {1, 1},
}

@(private)
knightDirections: [8][2]int = {
	{2, 1},
	{2, -1},
	{-2, 1},
	{-2, -1},
	{1, 2},
	{1, -2},
	{-1, 2},
	{-1, -2},
}

@(private)
pawnAttackTilesWhite: [2][2]int = {{-1, -1}, {-1, 1}}

@(private)
pawnAttackTilesBlack: [2][2]int = {{1, -1}, {1, 1}}

// Doesn't need to be in shared
selectedPieceLegalMoves: [dynamic][2]int

move :: proc(piece: ^gameObjects.Piece, targetTile: [2]int) -> bool {

	possibleMoves := getPossibleMoves(piece^)

	for possibleMove in possibleMoves {

		if possibleMove == targetTile {

			targetPiece := gameObjects.board.tiles[targetTile[0]][targetTile[1]]

			// check if castling
			if piece.ID == gameObjects.pieceIDs.king {

				//fmt.println("king move")

				// castle left
				if targetTile[1] == 2 && piece.tile[1] == 4 {

					move(gameObjects.board.tiles[piece.tile[0]][0], {piece.tile[0], 3})

				} /* else {

					fmt.println(
						"not castling left. targetTile[1]:",
						targetTile[1],
						"piece.tile[1]:",
						piece.tile[1],
					)

				}*/

				// castle right
				if targetTile[1] == 6 && piece.tile[1] == 4 {

					move(gameObjects.board.tiles[piece.tile[0]][7], {piece.tile[0], 5})

				} /* else {

					fmt.println(
						"not castling right. targetTile[1]:",
						targetTile[1],
						"piece.tile[1]:",
						piece.tile[1],
					)

				}*/

			}

			// capture if a piece is on that tile
			if targetPiece != nil {

				gameObjects.pieces[targetPiece.index] = nil

			}

			// set old tile to nil and new tile to piece pointer
			gameObjects.board.tiles[piece.tile[0]][piece.tile[1]] = nil
			piece.tile = possibleMove
			gameObjects.board.tiles[targetTile[0]][targetTile[1]] = piece


			piece.hasMoved = true


			return true

		}

	}

	return false

}

swapTurns :: proc() {

	if turn == globals.teamID.white {

		turn = globals.teamID.black

	} else {

		turn = globals.teamID.white

	}

}

getPossibleMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int

	switch piece.ID {

	case gameObjects.pieceIDs.king:
		moves = getKingMoves(piece)
	case gameObjects.pieceIDs.pawn:
		moves = getPawnMoves(piece)
	case gameObjects.pieceIDs.bishop:
		moves = getBishopMoves(piece)
	case gameObjects.pieceIDs.knight:
		moves = getKnightMoves(piece)
	case gameObjects.pieceIDs.rook:
		moves = getRookMoves(piece)
	case gameObjects.pieceIDs.queen:
		moves = getQueenMoves(piece)

	}

	return moves

}

@(private)
isDangerousTile :: proc(team: globals.teamID, row: int, col: int) -> bool {

	// Check if bishop, rook, or queen are attacking
	for direction in directions {

		if isDirectionDangerous(row, col, direction, team) {

			return true

		}

	}

	// Check if knight is attacking
	for direction in knightDirections {

		if isPieceAttackingTile(row, col, direction, team, gameObjects.pieceIDs.knight) {

			return true

		}

	}

	// Check if pawn is attacking

	pawnAttackTiles: [2][2]int

	if team == globals.teamID.white {

		pawnAttackTiles = pawnAttackTilesWhite

	} else {

		pawnAttackTiles = pawnAttackTilesBlack

	}

	for direction in pawnAttackTiles {

		if isPieceAttackingTile(row, col, direction, team, gameObjects.pieceIDs.pawn) {

			return true

		}

	}

	// Check if king is attacking
	for direction in directions {

		if isPieceAttackingTile(row, col, direction, team, gameObjects.pieceIDs.king) {

			return true

		}

	}

	return false

}

@(private)
isPieceAttackingTile :: proc(
	row: int,
	col: int,
	direction: [2]int,
	team: globals.teamID,
	pieceType: gameObjects.pieceIDs,
) -> bool {

	if inBounds(row + direction[0], col + direction[1]) {

		piece := gameObjects.board.tiles[row + direction[0]][col + direction[1]]

		if piece != nil {

			if !isSameTeam(team, row + direction[0], col + direction[1]) {

				if piece.ID == pieceType {

					return true
				} /*else {

					fmt.println("opposing team piece attacking it but not a knight", row, col)

				}*/


			}

			return false

		}

	}

	return false


}

@(private)
isPinned :: proc(piece: gameObjects.Piece) -> bool {

	return false

}

@(private)
inBounds :: proc(row: int, col: int) -> bool {

	if row < 8 && row >= 0 && col < 8 && col >= 0 {

		return true

	}

	return false

}

@(private)
isSameTeamPiece :: proc(piece: gameObjects.Piece, row: int, col: int) -> bool {

	otherPiece := gameObjects.board.tiles[row][col]

	if otherPiece != nil {

		if gameObjects.board.tiles[row][col].team == piece.team {

			return true

		}

	}


	return false

}

@(private)
isSameTeamTeam :: proc(team: globals.teamID, row: int, col: int) -> bool {

	otherPiece := gameObjects.board.tiles[row][col]

	if otherPiece != nil {

		if gameObjects.board.tiles[row][col].team == team {

			return true

		}

	}


	return false

}

@(private)
isSameTeam :: proc {
	isSameTeamPiece,
	isSameTeamTeam,
}


@(private)
traverseDirection :: proc(piece: gameObjects.Piece, direction: [2]int) -> [dynamic][2]int {

	moves: [dynamic][2]int

	currentRow := piece.tile[0]
	currentCol := piece.tile[1]

	for inBounds(currentRow + direction[0], currentCol + direction[1]) {


		currentRow += direction[0]
		currentCol += direction[1]

		if gameObjects.board.tiles[currentRow][currentCol] == nil {

			append(&moves, {currentRow, currentCol})

		} else {

			if !isSameTeam(piece, currentRow, currentCol) {

				append(&moves, {currentRow, currentCol})

			}

			break

		}

	}

	return moves

}

@(private)
isDirectionDangerous :: proc(row: int, col: int, direction: [2]int, team: globals.teamID) -> bool {

	currentRow := row
	currentCol := col

	for inBounds(currentRow + direction[0], currentCol + direction[1]) {

		currentRow += direction[0]
		currentCol += direction[1]

		currentPiece := gameObjects.board.tiles[currentRow][currentCol]

		if currentPiece != nil {

			if !isSameTeam(team, currentRow, currentCol) &&
			   currentPiece.ID != gameObjects.pieceIDs.king {

				switch abs(direction[0]) + abs(direction[1]) {

				//diagonal
				case 2:
					if currentPiece.ID == gameObjects.pieceIDs.bishop ||
					   currentPiece.ID == gameObjects.pieceIDs.queen {

						return true

					}

				// straight
				case 1:
					if currentPiece.ID == gameObjects.pieceIDs.rook ||
					   currentPiece.ID == gameObjects.pieceIDs.queen {

						return true
					}

				}

			}

			return false

		}

	}

	return false
}
