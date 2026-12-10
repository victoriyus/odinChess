package gameLogic

import "../gameObjects"

// @(private)
getQueenMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int

	append(&moves, ..getBishopMoves(piece)[:])
	append(&moves, ..getRookMoves(piece)[:])

	return moves

}
