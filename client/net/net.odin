package networking

import "core:fmt"
import "core:net"

tcp_client :: proc(ip: string, port: int) {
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

	}
	net.close(sock)
}

main :: proc() {

	tcp_client("127.0.0.1", 5999)

}
