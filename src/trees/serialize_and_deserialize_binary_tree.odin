package trees

import "core:container/queue"
import "core:fmt"
import "core:strconv"
import "core:strings"

// Time complexity: O(n) | Space complexity: O(n)

serialize_and_deserialize_binary_tree :: proc {
	serialize_binary_tree,
	deserialize_binary_tree,
}

serialize_binary_tree :: proc(
	root: ^Tree_Node,
	allocator := context.allocator,
	loc := #caller_location,
) -> string {
	data := make([dynamic]string)
	q: queue.Queue(^Tree_Node)
	queue.init(&q)
	defer {
		delete(data)
		queue.destroy(&q)
	}

	queue.enqueue(&q, root)
	for queue.len(q) > 0 {
		node := queue.dequeue(&q)
		if node == nil {
			append(&data, "N")
			continue
		}

		append(&data, fmt.tprint(node.val))
		queue.append(&q, node.left, node.right)
	}

	return strings.join(data[:], ",", allocator, loc)
}

deserialize_binary_tree :: proc(
	data: string,
	allocator := context.allocator,
	loc := #caller_location,
) -> ^Tree_Node {
	vals := strings.split(data, ",")
	q: queue.Queue(^Tree_Node)
	queue.init(&q)
	defer {
		delete(vals)
		queue.destroy(&q)
	}

	if vals[0] == "N" do return nil
	root := new(Tree_Node, allocator, loc)
	root.val, _ = strconv.parse_int(vals[0], 10)

	index := 1
	queue.enqueue(&q, root)
	for queue.len(q) > 0 {
		node := queue.dequeue(&q)
		if vals[index] != "N" {
			left_node := new(Tree_Node, allocator, loc)
			left_node.val, _ = strconv.parse_int(vals[index], 10)
			node.left = left_node
			queue.enqueue(&q, left_node)
		}
		index += 1

		if vals[index] != "N" {
			right_node := new(Tree_Node, allocator, loc)
			right_node.val, _ = strconv.parse_int(vals[index], 10)
			node.right = right_node
			queue.enqueue(&q, right_node)
		}
		index += 1
	}

	return root
}
