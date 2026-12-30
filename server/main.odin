package server

import "../shared/gameLogic"
import "../shared/gameObjects"
import "../shared/globals"
import "../shared/sharedNet"
import "core:container/queue"
import "core:fmt"
import "core:net"
import "core:slice"
import "core:thread"

whiteTaken := false
whiteQueue: ^queue.Queue([]u8)
blackQueue: ^queue.Queue([]u8)

handleMessage :: proc(
	sock: net.TCP_Socket,
	team: globals.teamID,
	opposingQueue: ^queue.Queue([]u8),
	selfQueue: ^queue.Queue([]u8),
) {

	buffer: [256]u8

	request: []u8 = {}
	awaitingRequest := false

	net.set_blocking(sock, false)

	for {

		bytes_recv, err_recv := net.recv_tcp(sock, buffer[:])

		if err_recv != nil {

			if err_recv != net.TCP_Recv_Error.Would_Block {

				fmt.println("Failed to receive data")
				continue

			}

		} else {

			received := buffer[:bytes_recv]
			requestFirstByte: u8

			if len(received) == 0 {
				fmt.println("Disconnecting client")
				break
			}

			//fmt.printfln("Server received [ %d bytes ]: %s", len(received), received)

			// if not waiting on incomplete request
			if len(request) == 0 {

				requestFirstByte = received[0]

			} else {

				requestFirstByte = request[0]

			}

			// Receive until request is valid
			if requestFirstByte == u8(sharedNet.PROTOCOL.response) {

				if bytes_recv + len(request) <
				   int(sharedNet.responseSize[cast(sharedNet.RESPONSES)requestFirstByte]) {

					//awaitingRequest = true
					request = slice.concatenate([][]u8{request, received})
					continue

				} else {

					request = received

				}


			} else {

				if bytes_recv + len(request) <
				   int(sharedNet.requestSize[cast(sharedNet.PROTOCOL)requestFirstByte]) {

					//awaitingRequest = true
					request = slice.concatenate([][]u8{request, received})
					continue

				} else {

					request = received

				}


			}

			responseData: []u8 = {}

			switch request[0] {

			case u8(sharedNet.PROTOCOL.requestTeam):
				responseData = {u8(sharedNet.RESPONSES.team), u8(globals.teamAsByte[team])}
				fmt.println("Assigned team:", team)

			case u8(sharedNet.PROTOCOL.move):
				oldTile, newTile := sharedNet.deserialize_move(&request)

				piece := gameObjects.board.tiles[oldTile[0]][oldTile[1]]

				if piece != nil {

					if piece.team != team || gameLogic.turn != team {

						fmt.println("Invalid move")
						responseData = {u8(sharedNet.RESPONSES.validMove), u8(0)}
						//sharedNet.sendAll(sock, {u8(sharedNet.RESPONSES.validMove), u8(0)})

					} else {

						if !gameLogic.move(piece, newTile) {

							fmt.println("Invalid move")
							//sharedNet.sendAll(sock, {u8(sharedNet.RESPONSES.validMove), u8(0)})
							responseData = {u8(sharedNet.RESPONSES.validMove), u8(0)}


						} else {

							gameLogic.swapTurns()
							//sharedNet.sendAll(sock, {u8(sharedNet.RESPONSES.validMove), u8(1)})
							responseData = {u8(sharedNet.RESPONSES.validMove), u8(1)}
							queue.enqueue(opposingQueue, slice.clone(request[:]))
							fmt.println("Valid move:", oldTile, "to", newTile)

						}

					}

				}

			//fmt.println("oldTile:", oldTile, "newTile:", newTile)

			}

			request = {}

			response: []u8 = slice.concatenate(
				[][]u8{{u8(sharedNet.PROTOCOL.response)}, responseData},
			)

			sharedNet.sendAll(sock, response)

		}


		if selfQueue.len != 0 {

			sharedNet.sendAll(sock, queue.dequeue(selfQueue))
			fmt.println("Sent data")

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

	whiteQueue = new(queue.Queue([]u8))
	blackQueue = new(queue.Queue([]u8))

	queue.init(whiteQueue)
	queue.init(blackQueue)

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

			thread.create_and_start_with_poly_data4(
				client,
				globals.teamID.white,
				blackQueue,
				whiteQueue,
				handleMessage,
			)
			whiteTaken = true

		} else {

			thread.create_and_start_with_poly_data4(
				client,
				globals.teamID.black,
				whiteQueue,
				blackQueue,
				handleMessage,
			)

		}

	}
	net.close(sock)
	fmt.println("Closed socket")
}

main :: proc() {

	gameObjects.initBoard()
	tcp_server("127.0.0.1", 5999)
}
