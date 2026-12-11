package gameObjects

import "../globals"
import "vendor:sdl3"

pieceIDs :: enum u8 {
	king,
	pawn,
	knight,
	bishop,
	rook,
	queen,
}

@(private)
pieceValues: []u8 = {0, 1, 3, 3, 5, 9}

Piece :: struct {
	tile:     [2]int,
	ID:       pieceIDs,
	value:    u8,
	team:     globals.teamID,
	image:    ^sdl3.Texture,
	index:    int,
	hasMoved: bool,
}

/*
62 for:
16 black pieces
16 white pieces
15 possible captured black pieces
15 possible captured white pieces
*/
pieces: [62]Maybe(Piece)
takenPiecesWhite: [16]Maybe(Piece)
takenPiecesBlack: [16]Maybe(Piece)

createPiece :: proc(
	pieceID: pieceIDs,
	pieceTeam: globals.teamID,
	row: int,
	col: int,
	index: int,
) -> Piece {

	piece: Piece

	piece.value = pieceValues[pieceID]
	piece.ID = pieceID
	piece.tile = {row, col}
	piece.team = pieceTeam
	piece.index = index
	piece.hasMoved = false

	return piece

}

/*
getLegalMoves :: proc(piece: Piece) -> [dynamic][2]int {

	switch piece.ID {

	case pieceIDs.king:
	case pieceIDs.pawn:
	case pieceIDs.bishop:
	case pieceIDs.knight:
	case pieceIDs.rook:
	case pieceIDs.queen:

	}

	return {{0, 1}, {1, 0}}

}
*/
