package gameObjects

@(private)
pieceIDs :: enum {
	king,
	pawn,
	bishop,
	knight,
	rook,
	queen,
}

@(private)
teamID :: enum {
	white,
	black,
}

@(private)
pieceValues: []u8 = {0, 1, 3, 3, 5, 9}

Piece :: struct {
	tile:  [2]u8,
	ID:    pieceIDs,
	value: u8,
	team:  teamID,
}

/*
62 for:
16 black pieces
16 white pieces
15 possible captured black pieces
15 possible captured white pieces
*/
pieces: [62]Maybe(Piece)

createPiece :: proc(pieceID: pieceIDs, pieceTeam: teamID, row: u8, col: u8) -> Piece {

	piece: Piece

	piece.value = pieceValues[pieceID]
	piece.ID = pieceID
	piece.tile = {row, col}
	piece.team = pieceTeam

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

draw :: proc(piece: Piece) -> bool {


	return true

}

move :: proc(piece: Piece, tile: [2]int) -> bool {

	return true

}

@(private)
getPossibleMoves :: proc(piece_id: pieceIDs) {

	switch piece_id {

	case pieceIDs.king:
	case pieceIDs.pawn:
	case pieceIDs.bishop:
	case pieceIDs.knight:
	case pieceIDs.rook:
	case pieceIDs.queen:

	}

}
