package trees

import "core:container/queue"

// Time complexity: O(n) | Space complexity: O(n)

count_good_nodes :: proc(root: ^Tree_Node) -> (good_nodes: int) {
	Tree_Level :: struct {
		using node: ^Tree_Node,
		max_val:    int,
	}

	q: queue.Queue(Tree_Level)
	queue.init(&q)
	defer queue.destroy(&q)

	queue.enqueue(&q, {node = root, max_val = min(int)})
	for queue.len(q) > 0 {
		node := queue.dequeue(&q)
		if node.val >= node.max_val do good_nodes += 1
		if node.left != nil do queue.enqueue(&q, {node = node.left, max_val = max(node.max_val, node.val)})
		if node.right != nil do queue.enqueue(&q, {node = node.right, max_val = max(node.max_val, node.val)})
	}
	return
}
