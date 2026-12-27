package server

import "../shared/gameLogic"
import "../shared/gameObjects"
import "../shared/globals"
import "../shared/sharedNet"
import "core:fmt"
import "core:net"
import "core:thread"

whiteTaken := false

handleMessage :: proc(sock: net.TCP_Socket, team: globals.teamID) {

	buffer: [256]u8

	for {
		bytes_recv, err_recv := net.recv_tcp(sock, buffer[:])

		if err_recv != nil {
			fmt.println("Failed to receive data")
		}

		received := buffer[:bytes_recv]

		if len(received) == 0 {
			fmt.println("Disconnecting client")
			break
		}

		fmt.printfln("Server received [ %d bytes ]: %s", len(received), received)

		switch received[0] {

		case u8(sharedNet.PROTOCOL.move):
			if len(received) == 5 {
				oldTile, newTile := sharedNet.deserialize_move(&received)

				piece := gameObjects.board.tiles[oldTile[0]][oldTile[1]]

				if piece != nil {

					if piece.team != team || gameLogic.turn != team {

						fmt.println("Invalid move")

					} else {

						if !gameLogic.move(piece, newTile) {

							fmt.println("Invalid move")


						} else {

							gameLogic.swapTurns()

						}

					}

				}

				fmt.println("oldTile:", oldTile, "newTile:", newTile)


			}

		}

		/*
		bytes_sent, err_send := net.send_tcp(sock, received)
		if err_send != nil {
			fmt.println("Failed to send data")
		}
		sent := received[:bytes_sent]
		fmt.printfln("Server sent [ %d bytes ]: %s", len(sent), sent)
		*/
	}
	net.close(sock)

}

tcp_server :: proc(ip: string, port: int) {
	local_addr, ok := net.parse_ip4_address(ip)
	if !ok {
		fmt.println("Failed to parse IP address")
		return
	}
	endpoint := net.Endpoint {
		address = local_addr,
		port    = port,
	}
	sock, err := net.listen_tcp(endpoint)
	if err != nil {
		fmt.println("Failed to listen on TCP")
		return
	}
	fmt.printfln("Listening on TCP: %s", net.endpoint_to_string(endpoint))
	for {

		client, _, err_accept := net.accept_tcp(sock)
		if err_accept != nil {
			fmt.println("Failed to accept TCP connection")
			continue
		}

		fmt.println("Accepted connection")

		if !whiteTaken {

			thread.create_and_start_with_poly_data2(client, globals.teamID.white, handleMessage)
			whiteTaken = true

		} else {

			thread.create_and_start_with_poly_data2(client, globals.teamID.black, handleMessage)

		}

	}
	net.close(sock)
	fmt.println("Closed socket")
}

main :: proc() {

	gameObjects.initBoard()
	tcp_server("127.0.0.1", 5999)
}
