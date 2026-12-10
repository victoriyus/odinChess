package gameObjects

import "../globals"

import "core:fmt"
import "core:strconv"
import "core:unicode"
DEFAULT_POSITION :: "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"

Board :: struct {
	tiles: [8][8]^Piece,
}

initBoard :: proc() -> Board {

	board: Board
	board.tiles = interpretFEN(DEFAULT_POSITION)

	return board
}

printBoard :: proc(board: Board) {

	for row in board.tiles {

		for col in row {

			fmt.print(col, "")

		}

		fmt.println()

	}

}

@(private)
interpretFEN :: proc(fen: string) -> [8][8]^Piece {

	tiles: [8][8]^Piece

	stringIndex := 0
	pieceIndex := 0

	for row := 0; row < 8; row += 1 {

		for col := 0; col < 8; col += 1 {

			//fmt.println("Row:", row, ", Col:", col, "FEN char:", rune(fen[stringIndex]))

			if unicode.is_alpha(rune(fen[stringIndex])) {

				team :=
					unicode.is_lower(rune(fen[stringIndex])) ? globals.teamID.black : globals.teamID.white

				switch unicode.to_lower(rune(fen[stringIndex])) {

				case 'p':
					pieces[pieceIndex] = createPiece(pieceIDs.pawn, team, u8(row), u8(col))
				case 'k':
					pieces[pieceIndex] = createPiece(pieceIDs.king, team, u8(row), u8(col))
				case 'b':
					pieces[pieceIndex] = createPiece(pieceIDs.bishop, team, u8(row), u8(col))
				case 'n':
					pieces[pieceIndex] = createPiece(pieceIDs.knight, team, u8(row), u8(col))
				case 'r':
					pieces[pieceIndex] = createPiece(pieceIDs.rook, team, u8(row), u8(col))
				case 'q':
					pieces[pieceIndex] = createPiece(pieceIDs.queen, team, u8(row), u8(col))
				}

				currentPiece, ok := &pieces[pieceIndex].?

				tiles[row][col] = ok ? currentPiece : nil

				pieceIndex += 1

			} else if unicode.is_number(rune(fen[stringIndex])) {

				convertedToInt, ok := strconv.digit_to_int(rune(fen[stringIndex]))

				for i in col ..< convertedToInt {

					tiles[row][col] = nil

					col += 1

				}

			} else {

				col -= 1

			}

			stringIndex += 1

		}

	}

	return tiles

}
