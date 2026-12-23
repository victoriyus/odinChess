package networking

import "../../shared/sharedNet"
import "core:container/queue"
import "core:slice"

sendMove :: proc(oldTile: [2]int, newTile: [2]int) {

	move := sharedNet.serialize_move(oldTile, newTile)
	packetCopy := slice.clone(move[:])

	queue.enqueue(packetQueue, packetCopy)

}
