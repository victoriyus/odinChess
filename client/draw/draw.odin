package draw

import "../../shared/gameLogic"
import "../../shared/gameObjects"
import "../../shared/globals"
import "../clientGlobals"
import "../logic"
import "core:fmt"
import sdl3 "vendor:sdl3"
import image "vendor:sdl3/image"

@(private)
board: ^sdl3.Texture
@(private)
boardRect: sdl3.FRect = {
	f32(globals.window_width) * 0.125,
	0,
	f32(globals.window_width) * 0.75,
	f32(globals.window_height),
}
@(private)
drawRect: sdl3.FRect

@(private)
selectedPieceRect: sdl3.FRect = {f32(globals.window_width) / 8, 0, 60, 60}

@(private)
legalMovesRect: sdl3.FRect = {f32(globals.window_width) / 8, 0, 60, 60}


@(private)
pieceNames :: enum {
	whiteKing,
	whitePawn,
	whiteKnight,
	whiteBishop,
	whiteRook,
	whiteQueen,
	blackKing,
	blackPawn,
	blackKnight,
	blackBishop,
	blackRook,
	blackQueen,
}

@(private)
pieceImagePaths := [pieceNames]cstring {
	.whiteKing   = "assets/pieces_png/white-king.png",
	.whitePawn   = "assets/pieces_png/white-pawn.png",
	.whiteKnight = "assets/pieces_png/white-knight.png",
	.whiteBishop = "assets/pieces_png/white-bishop.png",
	.whiteRook   = "assets/pieces_png/white-rook.png",
	.whiteQueen  = "assets/pieces_png/white-queen.png",
	.blackKing   = "assets/pieces_png/black-king.png",
	.blackPawn   = "assets/pieces_png/black-pawn.png",
	.blackKnight = "assets/pieces_png/black-knight.png",
	.blackBishop = "assets/pieces_png/black-bishop.png",
	.blackRook   = "assets/pieces_png/black-rook.png",
	.blackQueen  = "assets/pieces_png/black-queen.png",
}

@(private)
pieceImages: [pieceNames]^sdl3.Texture

init :: proc(renderer: ^sdl3.Renderer) {

	board = initTexture(renderer, "assets/board.png")

	for name in pieceNames {

		pieceImages[name] = initTexture(renderer, pieceImagePaths[name])

	}

	for &piece in gameObjects.pieces {

		piece, ok := &piece.?

		if ok {

			if piece.team == globals.teamID.white {

				switch piece.ID {

				case gameObjects.pieceIDs.king:
					piece.image = pieceImages[pieceNames.whiteKing]
				case gameObjects.pieceIDs.pawn:
					piece.image = pieceImages[pieceNames.whitePawn]
				case gameObjects.pieceIDs.knight:
					piece.image = pieceImages[pieceNames.whiteKnight]
				case gameObjects.pieceIDs.bishop:
					piece.image = pieceImages[pieceNames.whiteBishop]
				case gameObjects.pieceIDs.rook:
					piece.image = pieceImages[pieceNames.whiteRook]
				case gameObjects.pieceIDs.queen:
					piece.image = pieceImages[pieceNames.whiteQueen]

				}

			} else {

				switch piece.ID {

				case gameObjects.pieceIDs.king:
					piece.image = pieceImages[pieceNames.blackKing]
				case gameObjects.pieceIDs.pawn:
					piece.image = pieceImages[pieceNames.blackPawn]
				case gameObjects.pieceIDs.knight:
					piece.image = pieceImages[pieceNames.blackKnight]
				case gameObjects.pieceIDs.bishop:
					piece.image = pieceImages[pieceNames.blackBishop]
				case gameObjects.pieceIDs.rook:
					piece.image = pieceImages[pieceNames.blackRook]
				case gameObjects.pieceIDs.queen:
					piece.image = pieceImages[pieceNames.blackQueen]

				}

			}

			//fmt.println("initialized piece with image:", piece.image)

			//fmt.println(piece.image)

		}


	}

}

@(private)
updateRects :: proc() {

	boardRect = {
		f32(globals.window_width) * 0.125,
		0,
		f32(globals.window_width) * 0.75,
		f32(globals.window_height),
	}

}

draw :: proc(renderer: ^sdl3.Renderer) {


	//fmt.println("window width:", globals.window_width, "window height:", globals.window_height)

	/*
	fmt.println(
		f32(globals.window_width) * 0.25,
		0,
		f32(globals.window_width) * 0.75,
		f32(globals.window_height),
	)
	*/

	updateRects()

	// board
	sdl3.RenderTexture(renderer, board, nil, &boardRect)

	// selectedPiece
	drawSelectedTile(renderer)

	// legal moves
	drawLegalMoves(renderer)

	for i in 0 ..< 32 {

		piece, ok := gameObjects.pieces[i].?

		if ok {

			drawRect = {
				f32(logic.correctRowOrColByTeam(piece.tile[1])) *
					f32(globals.window_width) *
					0.75 /
					8 +
				f32(globals.window_width) / 8,
				f32(logic.correctRowOrColByTeam(piece.tile[0])) * f32(globals.window_height) / 8,
				f32(globals.window_width) * 0.75 / 8,
				f32(globals.window_height) / 8,
			}

			sdl3.RenderTexture(renderer, piece.image, nil, &drawRect)

		}

	}

}

@(private)
initTexture :: proc(renderer: ^sdl3.Renderer, texturePath: cstring) -> ^sdl3.Texture {

	texture := image.LoadTexture(renderer, texturePath)

	if texture == nil {

		fmt.printf("Couldn't init", texturePath)

	}

	return texture

}

@(private)
drawSelectedTile :: proc(renderer: ^sdl3.Renderer) {

	if globals.isSelectedTile {

		selectedPieceRect.w = globals.window_width * 0.75 / 8
		selectedPieceRect.h = globals.window_height / 8
		selectedPieceRect.x =
			globals.window_width / 8 +
			selectedPieceRect.w * f32(logic.correctRowOrColByTeam(globals.selectedTile[1]))
		selectedPieceRect.y =
			selectedPieceRect.h * f32(logic.correctRowOrColByTeam(globals.selectedTile[0]))

		sdl3.SetRenderDrawColor(renderer, 255, 255, 0, 255)
		sdl3.RenderFillRect(renderer, &selectedPieceRect)

	}

}

@(private)
drawLegalMoves :: proc(renderer: ^sdl3.Renderer) {

	if globals.isSelectedTile {

		for move in gameLogic.selectedPieceLegalMoves {

			legalMovesRect.w = globals.window_width * 0.75 / 8
			legalMovesRect.h = globals.window_height / 8
			legalMovesRect.x =
				globals.window_width / 8 +
				legalMovesRect.w * f32(logic.correctRowOrColByTeam(move[1]))
			legalMovesRect.y = legalMovesRect.h * f32(logic.correctRowOrColByTeam(move[0]))

			sdl3.SetRenderDrawColor(renderer, 255, 255, 255, 255)
			sdl3.RenderFillRect(renderer, &legalMovesRect)

		}


	}

}
