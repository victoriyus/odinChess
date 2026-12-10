package gameLogic

import "../gameObjects"

//@(private)
getBishopMoves :: proc(piece: gameObjects.Piece) -> [dynamic][2]int {

	moves: [dynamic][2]int

	// up-left, up-right, down-left, down-right
	append(&moves, ..traverseDirection(piece, directions[directionNames.upLeft])[:])
	append(&moves, ..traverseDirection(piece, directions[directionNames.upRight])[:])
	append(&moves, ..traverseDirection(piece, directions[directionNames.downLeft])[:])
	append(&moves, ..traverseDirection(piece, directions[directionNames.downRight])[:])

	return moves

}
