package sharedNet

import "core:net"

sendAll :: proc(socket: net.TCP_Socket, data: []u8) {

	currentSent := 0

	for currentSent < len(data) {

		received, error := net.send_tcp(socket, data)

		currentSent += received

	}

}
