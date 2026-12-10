package gameLogic

import "../gameObjects"
import "../globals"

@(private)
turn: globals.teamID

move :: proc(piece: gameObjects.Piece, tile: [2]int) -> bool {

	return true

}

@(private)
getPossibleMoves :: proc(piece_id: gameObjects.pieceIDs) {

	switch piece_id {

	case gameObjects.pieceIDs.king:
	case gameObjects.pieceIDs.pawn:
	case gameObjects.pieceIDs.bishop:
	case gameObjects.pieceIDs.knight:
	case gameObjects.pieceIDs.rook:
	case gameObjects.pieceIDs.queen:

	}

}
