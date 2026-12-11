package gameLogic

import "../gameObjects"
import "../globals"
import "core:fmt"

@(private)
turn: globals.teamID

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

move :: proc(piece: ^gameObjects.Piece, targetTile: [2]int) -> bool {

	possibleMoves := getPossibleMoves(piece^)

	for possibleMove in possibleMoves {

		if possibleMove == targetTile {

			targetPiece := gameObjects.board.tiles[targetTile[0]][targetTile[1]]

			if targetPiece != nil {

				gameObjects.pieces[targetPiece.index] = nil

			}
			gameObjects.board.tiles[piece.tile[0]][piece.tile[1]] = nil
			piece.tile = possibleMove
			gameObjects.board.tiles[targetTile[0]][targetTile[1]] = piece

			return true

		}

	}

	return false

}

@(private)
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
isDangerousTile :: proc() -> bool {

	return false

}

@(private)
isPinned :: proc() -> bool {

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
isSameTeam :: proc(piece: gameObjects.Piece, row: int, col: int) -> bool {

	if gameObjects.board.tiles[row][col].team == piece.team {

		return true

	}

	return false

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
