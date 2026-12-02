package gameObjects

@(private)
piece_IDS :: enum {
	king,
	pawn,
	bishop,
	knight,
	rook,
	queen,
}

@(private)
Piece :: struct {
	tile:  [2]int,
	ID:    piece_IDS,
	value: i8,
}

getLegalMoves :: proc(piece: Piece) -> [dynamic][2]int {

	switch piece.ID {

	case piece_IDS.king:
	case piece_IDS.pawn:
	case piece_IDS.bishop:
	case piece_IDS.knight:
	case piece_IDS.rook:
	case piece_IDS.queen:

	}

	return {{0, 1}, {1, 0}}

}

draw :: proc(piece: Piece) -> bool {


	return true

}

move :: proc(piece: Piece, tile: [2]int) -> bool {

	return true

}

@(private)
getPossibleMoves :: proc(piece_id: piece_IDS) {

	switch piece_id {

	case piece_IDS.king:
	case piece_IDS.pawn:
	case piece_IDS.bishop:
	case piece_IDS.knight:
	case piece_IDS.rook:
	case piece_IDS.queen:

	}

}
