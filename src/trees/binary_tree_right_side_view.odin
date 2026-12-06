package trees

import "core:container/queue"

// Time complexity: O(n) | Space complexity: O(n)

right_side_view :: proc(
	root: ^Tree_Node,
	allocator := context.allocator,
	loc := #caller_location,
) -> [dynamic]int {
	view := make([dynamic]int, allocator, loc)
	if root == nil do return view

	q: queue.Queue(^Tree_Node)
	defer queue.destroy(&q)
	queue.append(&q, root)

	for queue.len(q) > 0 {
		right_side: ^Tree_Node

		for i := queue.len(q); i > 0; i -= 1 {
			node := queue.dequeue(&q)
			if node == nil do continue
			right_side = node
			queue.append(&q, node.left, node.right)
		}
		if right_side != nil do append(&view, right_side.val)
	}

	return view
}
