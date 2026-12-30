package networking

import "../../shared/gameLogic"
import "../../shared/gameObjects"
import "../../shared/globals"
import "../../shared/sharedNet"
import "../clientGlobals"
import "core:container/queue"
import "core:fmt"
import "core:net"
import "core:thread"

packetQueue: ^queue.Queue([]u8)
moveValidated := false
validMove := false

tcp_client :: proc(ip: string, port: int, packetQueue: ^queue.Queue([]u8)) {

	defer queue.destroy(packetQueue)

	received: [256]u8

	local_addr, ok := net.parse_ip4_address(ip)
	if !ok {
		fmt.println("Failed to parse IP address")
		return
	}
	sock, err := net.dial_tcp_from_address_and_port(local_addr, port)
	if err != nil {
		fmt.println("Failed to connect to server")
		return
	}

	net.set_blocking(sock, false)

	queue.enqueue(packetQueue, {u8(sharedNet.PROTOCOL.requestTeam)})

	for {

		if packetQueue.len != 0 {

			data := queue.dequeue(packetQueue)

			sharedNet.sendAll(sock, data)
			fmt.println("Sent packet:", data)


		}

		bytes_read, error := net.recv_tcp(sock, received[:])

		if error == nil && bytes_read != 0 {

			switch received[0] {

			case u8(sharedNet.PROTOCOL.response):
				switch received[1] {

				case u8(sharedNet.RESPONSES.team):
					clientGlobals.teamReceived = true
					clientGlobals.assignedTeam = cast(globals.teamID)received[2]
					//received[2] == 0 ? globals.teamID.white : globals.teamID.black
					fmt.println(
						"Team assigned",
						clientGlobals.assignedTeam,
						"byte received:",
						received[2],
					)

				case u8(sharedNet.RESPONSES.validMove):
					moveValidated = true
					validMove = bool(received[2])
					fmt.println("Move is:", validMove)

					if !validMove {

						// TODO: undo move

					}

				}


			case u8(sharedNet.PROTOCOL.move):
				fmt.println("Received move from server")
				piece := gameObjects.board.tiles[received[1]][received[2]]

				if piece != nil {

					if gameLogic.move(piece, {int(received[3]), int(received[4])}) {

						fmt.println("Executed move from server")
						gameLogic.swapTurns()

					} else {

						fmt.println("Server sent invalid move")

					}

				} else {

					fmt.println("Server sent invalid move")

				}

			}

		}


	}

	net.close(sock)
}

init :: proc() {

	//packetQueue: queue.Queue([dynamic]u8)
	packetQueue = new(queue.Queue([]u8))
	queue.init(packetQueue)

	//tcp_client("127.0.0.1", 5999, &packetQueue)

	thread.create_and_start_with_poly_data3("127.0.0.1", 5999, packetQueue, tcp_client)

}

/*
   main :: proc() {

   tcp_client("127.0.0.1", 5999)

   }
   */
