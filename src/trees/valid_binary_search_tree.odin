package trees

import "core:container/queue"

// Time complexity: O(n) | Space complexity: O(n)

is_valid_binary_search_tree :: proc(root: ^Tree_Node) -> bool {
	if root == nil do return true

	Tree_Level :: struct {
		node:      ^Tree_Node,
		left_val:  int,
		right_val: int,
	}
	q: queue.Queue(Tree_Level)
	queue.init(&q)
	defer queue.destroy(&q)

	queue.enqueue(&q, Tree_Level{node = root, left_val = min(int), right_val = max(int)})
	for queue.len(q) > 0 {
		tree_level := queue.dequeue(&q)
		node := tree_level.node

		if !(tree_level.left_val < node.val && node.val < tree_level.right_val) do return false
		if node.left != nil do queue.enqueue(&q, Tree_Level{node = node.left, left_val = tree_level.left_val, right_val = node.val})
		if node.right != nil do queue.enqueue(&q, Tree_Level{node = node.right, left_val = node.val, right_val = tree_level.right_val})
	}

	return true
}
