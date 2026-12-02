package main

import "core:fmt"
import sdl "vendor:sdl3"

WINDOW_WIDTH :: 1280
WINDOW_HEIGHT :: 720

main :: proc() {
	if !sdl.Init({.VIDEO}) {
		fmt.eprintfln("SDL_Init failed: %s", sdl.GetError())
		return
	}
	defer sdl.Quit()

	window: ^sdl.Window
	renderer: ^sdl.Renderer
	if !sdl.CreateWindowAndRenderer(
		"Odin + SDL3",
		WINDOW_WIDTH,
		WINDOW_HEIGHT,
		{.RESIZABLE},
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
				if event.key.scancode == .ESCAPE {
					break main_loop
				}
			}
		}

		sdl.SetRenderDrawColor(renderer, 24, 24, 32, 255)
		sdl.RenderClear(renderer)
		sdl.RenderPresent(renderer)
	}
}
