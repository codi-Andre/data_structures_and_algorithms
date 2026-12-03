package trees

// Time complexity: O(n) | Space complexity: O(n)

diameter_of_binary_tree :: proc(root: ^Tree_Node) -> (diameter: int) {
	stack, pair := make([dynamic]^Tree_Node), make(map[^Tree_Node][2]int)
	defer {
		delete(stack)
		delete(pair)
	}
	append(&stack, root)
	pair[nil] = [2]int{}

	for len(stack) > 0 {
		node := stack[len(stack) - 1]
		if node.left != nil && node.left not_in pair {
			append(&stack, node.left)
		} else if node.right != nil && node.right not_in pair {
			append(&stack, node.right)
		} else {
			node = pop(&stack)
			left := pair[node.left]
			right := pair[node.right]

			height := 1 + max(left.y, right.y)
			diameter := max(left.y + right.y, left.x, right.x)

			pair[node] = [2]int{diameter, height}
		}
	}
	return pair[root].x
}
