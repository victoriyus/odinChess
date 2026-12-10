package gameLogic

import "../gameObjects"
import "../globals"
import "core:fmt"

@(private)
turn: globals.teamID

move :: proc(piece: ^gameObjects.Piece, tile: [2]u8) -> bool {

	possibleMoves := getPossibleMoves(piece^)

	for move in possibleMoves {

		if move == tile {

			gameObjects.board.tiles[piece.tile[0]][piece.tile[1]] = nil
			piece.tile = move
			gameObjects.board.tiles[tile[0]][tile[1]] = piece

			return true

		} else {

			fmt.println(move, tile)

		}

	}

	return false

}

@(private)
getPossibleMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]u8 {

	moves: [dynamic][2]u8

	switch piece.ID {

	case gameObjects.pieceIDs.king:
		moves = getKingMoves(piece)
	case gameObjects.pieceIDs.pawn:
	case gameObjects.pieceIDs.bishop:
	case gameObjects.pieceIDs.knight:
	case gameObjects.pieceIDs.rook:
	case gameObjects.pieceIDs.queen:

	}

	return moves

}

getKingMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]u8 {

	moves: [dynamic][2]u8
	sameTeam: bool

	for row in int(piece.tile[0]) - 1 ..< int(piece.tile[0]) + 2 {

		for col in int(piece.tile[1]) - 1 ..< int(piece.tile[1]) + 2 {

			sameTeam = false

			if inBounds(row, col) {

				if gameObjects.board.tiles[row][col] != nil {

					sameTeam = gameObjects.board.tiles[row][col].team == piece.team

				}

				if !sameTeam && !isDangerousTile() && !isPinned() {

					append(&moves, {u8(row), u8(col)})

				}

			}


		}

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
