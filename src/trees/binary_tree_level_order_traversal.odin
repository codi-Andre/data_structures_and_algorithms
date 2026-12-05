package trees

import "core:container/queue"

// Time complexity: O(n) | Space complexity: O(n)

level_order_traversal :: proc(
	root: ^Tree_Node,
	allocator := context.allocator,
	loc := #caller_location,
) -> [dynamic][dynamic]int {
	traversal := make([dynamic][dynamic]int, allocator, loc)
	if root == nil do return traversal

	q: queue.Queue(^Tree_Node)
	queue.init(&q)
	defer queue.destroy(&q)

	queue.append(&q, root)
	for queue.len(q) > 0 {
		level := make([dynamic]int, allocator, loc)

		for i := queue.len(q); i > 0; i -= 1 {
			node := queue.dequeue(&q)
			if node == nil do continue
			append(&level, node.val)
			queue.push(&q, node.left, node.right)
		}

		if len(level) > 0 do append(&traversal, level)
	}

	return traversal
}
