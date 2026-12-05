package server

import "core:fmt"
import "core:net"

handleMessage :: proc(sock: net.TCP_Socket) {}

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
	}
	net.close(sock)
	fmt.println("Closed socket")
}

main :: proc() {
	tcp_server("127.0.0.1", 5999)
}
