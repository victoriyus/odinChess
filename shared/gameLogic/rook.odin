package gameLogic

import "../gameObjects"

// @(private)
getRookMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int

	// down-right, up-right, down-left, down-right
	append(&moves, ..traverseDirection(piece, directions[directionNames.up])[:])
	append(&moves, ..traverseDirection(piece, directions[directionNames.down])[:])
	append(&moves, ..traverseDirection(piece, directions[directionNames.left])[:])
	append(&moves, ..traverseDirection(piece, directions[directionNames.right])[:])

	return moves

}
