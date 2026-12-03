package trees

// Time complexity: O(n) | Space complexity: O(n)

is_balanced :: proc(root: ^Tree_Node) -> bool {
	stack, heights := make([dynamic]^Tree_Node), make(map[^Tree_Node]int)
	defer {
		delete(stack)
		delete(heights)
	}

	if root == nil do return true
	append(&stack, root)
	heights[nil] = 0

	for len(stack) > 0 {
		node := stack[len(stack) - 1]
		if node.left != nil && node.left not_in heights {
			append(&stack, node.left)
		} else if node.right != nil && node.right not_in heights {
			append(&stack, node.right)
		} else {
			node = pop(&stack)
			left, right := heights[node.left], heights[node.right]
			heights[node] = 1 + max(left, right)

			if abs(left - right) > 1 do return false
		}
	}
	return true
}
