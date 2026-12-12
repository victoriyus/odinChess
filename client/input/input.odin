package input

import "../../shared/gameLogic"
import "../../shared/gameObjects"
import "../../shared/globals"

processMouse :: proc(mouseX: f32, mouseY: f32) {

	//@TODO make this based off dynamic window size
	xOffset := f32(globals.window_width / 8)
	yOffset := f32(0)

	boardX := mouseX - xOffset
	boardY := mouseY - yOffset

	if boardX < 0 || boardX > 480 || boardY < 0 || boardY > 480 {

		// Not board
		return

	}

	row := int(mouseY / 60)
	col := int((mouseX - xOffset) / 60)

	if globals.isSelectedTile == true {

		if globals.selectedTile != {row, col} {

			if gameObjects.board.tiles[globals.selectedTile[0]][globals.selectedTile[1]] != nil {

				if gameLogic.move(
					gameObjects.board.tiles[globals.selectedTile[0]][globals.selectedTile[1]],
					{row, col},
				) {

					globals.isSelectedTile = false

				} else {

					globals.selectedTile = {row, col}


					gameLogic.selectedPieceLegalMoves = gameLogic.getPossibleMoves(
						gameObjects.board.tiles[row][col]^,
					)

				}

			}

		}


	} else {

		if gameObjects.board.tiles[row][col] != nil {

			globals.isSelectedTile = true
			globals.selectedTile = {row, col}

			gameLogic.selectedPieceLegalMoves = gameLogic.getPossibleMoves(
				gameObjects.board.tiles[row][col]^,
			)

		}

	}

}
