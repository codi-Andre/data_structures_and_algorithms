package trees

// Time complexity: O(n) | Space complexity: O(n)

binary_tree_maximum_path_sum :: proc(root: ^Tree_Node) -> (max_path: int) {
	stack, path := make([dynamic]^Tree_Node), make(map[^Tree_Node]int)
	defer {
		delete(stack)
		delete(path)
	}

	path[nil] = 0
	max_path = root.val
	append(&stack, root)
	for len(&stack) > 0 {
		node := stack[len(&stack) - 1]
		if node.left != nil && node.left not_in path {
			append(&stack, node.left)
		} else if node.right != nil && node.right not_in path {
			append(&stack, node.right)
		} else {
			node = pop(&stack)
			left_max := max(0, path[node.left])
			right_max := max(0, path[node.right])

			max_path = max(max_path, node.val + left_max + right_max)
			path[node] = node.val + max(left_max, right_max)
		}
	}

	return
}
