package gameObjects

DEFAULT_POSITION :: "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"

Board :: struct {
	tiles: [8][8]^Piece,
}

initBoard :: proc() -> Board {

	board: Board

}

@(private)
interpretFEN :: proc(fen: string) {

	//TODO

}
