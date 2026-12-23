package networking

import "core:container/queue"
import "core:fmt"
import "core:net"
import "core:thread"

packetQueue: ^queue.Queue([]u8)

tcp_client :: proc(ip: string, port: int, packetQueue: ^queue.Queue([]u8)) {

	defer queue.destroy(packetQueue)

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
	for {

		if packetQueue.len != 0 {

			data := queue.dequeue(packetQueue)

			net.send_tcp(sock, data[:])
			fmt.println("Sent packet:", data)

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
