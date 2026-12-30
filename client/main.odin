package main

import "core:fmt"
import sdl "vendor:sdl3"

import "../shared/gameLogic"
import "../shared/gameObjects"
import "../shared/globals"
import "clientGlobals"
import "draw"
import "input"
import "net"

main :: proc() {
	if !sdl.Init({.VIDEO}) {
		fmt.eprintfln("SDL_Init failed: %s", sdl.GetError())
		return
	}
	defer sdl.Quit()

	gameObjects.initBoard()
	net.init()

	window: ^sdl.Window
	renderer: ^sdl.Renderer
	if !sdl.CreateWindowAndRenderer(
		"Odin + SDL3",
		i32(globals.window_width),
		i32(globals.window_height),
		{.RESIZABLE},
		//{},
		&window,
		&renderer,
	) {
		fmt.eprintfln("CreateWindowAndRenderer failed: %s", sdl.GetError())
		return
	}

	defer sdl.DestroyWindow(window)
	defer sdl.DestroyRenderer(renderer)

	sdl.SetRenderVSync(renderer, 1)

	last := sdl.GetTicksNS()

	draw.init(renderer)
	//gameObjects.printBoard()

	// Stall until team is received
	for clientGlobals.teamReceived == false {


	}

	main_loop: for {

		now := sdl.GetTicksNS()
		dt := f32(now - last) / 1e9
		last = now

		event: sdl.Event
		for sdl.PollEvent(&event) {
			#partial switch event.type {
			case .QUIT:
				break main_loop
			case .KEY_DOWN:
				/*
				if event.key.scancode == .W {
					fmt.println(gameLogic.getBishopMoves(gameObjects.board.tiles[0][2]^))
					fmt.println(gameLogic.getQueenMoves(gameObjects.board.tiles[0][3]^))
					fmt.println(gameLogic.getRookMoves(gameObjects.board.tiles[0][0]^))
				}
				*/
				if event.key.scancode == .ESCAPE {
					break main_loop
				}
				if event.key.scancode == .P {

					gameLogic.swapTurns()


				}
			case .MOUSE_BUTTON_DOWN:
				if globals.mouseDown == false {

					globals.mouseDown = true
					input.processMouse(event.button.x, event.button.y)

				}
			case .MOUSE_BUTTON_UP:
				globals.mouseDown = false

			case .WINDOW_RESIZED:
				globals.window_width = f32(event.window.data1)
				globals.window_height = f32(event.window.data2)

			}

		}

		sdl.SetWindowAspectRatio(window, 640.0 / 480.0, 640.0 / 480.0)

		sdl.SetRenderDrawColor(renderer, 24, 24, 32, 255)
		sdl.RenderClear(renderer)
		draw.draw(renderer)
		sdl.RenderPresent(renderer)
	}
}
