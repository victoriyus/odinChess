package input

import "../../shared/gameLogic"
import "../../shared/gameObjects"
import "../../shared/globals"
import "../clientGlobals"
import "../logic"
import "core:fmt"

processMouse :: proc(mouseX: f32, mouseY: f32) {

	//@TODO make this based off dynamic window size
	xOffset := globals.window_width / 8
	yOffset := f32(0)

	boardX := mouseX - xOffset
	boardY := mouseY - yOffset

	if boardX < 0 ||
	   boardX > globals.window_width * 0.875 - xOffset ||
	   boardY < 0 ||
	   boardY > globals.window_height {

		// Not board
		return

	}

	row := logic.correctRowOrColByTeam(int(mouseY / (globals.window_height / 8)))
	col := logic.correctRowOrColByTeam(int((mouseX - xOffset) / (globals.window_width * 0.75 / 8)))
	//row := int(mouseY / (globals.window_height / 8))

	//fmt.println("row:", row, "col:", col)

	if globals.isSelectedTile == true {

		if globals.selectedTile != {row, col} {

			if gameObjects.board.tiles[globals.selectedTile[0]][globals.selectedTile[1]] != nil {

				/*
				if gameLogic.move(
					gameObjects.board.tiles[globals.selectedTile[0]][globals.selectedTile[1]],
					{row, col},
				) {

					globals.isSelectedTile = false
				*/

				if logic.move(
					gameObjects.board.tiles[globals.selectedTile[0]][globals.selectedTile[1]],
					{row, col},
				) {

					globals.isSelectedTile = false


				} else {

					globals.selectedTile = {row, col}

					if gameObjects.board.tiles[row][col] != nil &&
					   gameObjects.board.tiles[row][col].team == gameLogic.turn {

						gameLogic.selectedPieceLegalMoves = gameLogic.getPossibleMoves(
							gameObjects.board.tiles[row][col]^,
						)
					} else {

						globals.isSelectedTile = false

					}

				}

			}

		}


	} else {

		if gameObjects.board.tiles[row][col] != nil && clientGlobals.teamReceived {

			if gameObjects.board.tiles[row][col].team == gameLogic.turn &&
			   gameObjects.board.tiles[row][col].team == clientGlobals.assignedTeam {

				globals.isSelectedTile = true
				globals.selectedTile = {row, col}

				gameLogic.selectedPieceLegalMoves = gameLogic.getPossibleMoves(
					gameObjects.board.tiles[row][col]^,
				)

			}

		}

	}

}
