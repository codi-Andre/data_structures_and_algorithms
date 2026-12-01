package trees

// Time complexity: O(n) | Space complexity: O(n)

is_same_tree :: proc(p, q: ^Tree_Node) -> bool {
	stack := make([dynamic][2]^Tree_Node)
	defer delete(stack)

	append(&stack, [2]^Tree_Node{p, q})
	for len(stack) > 0 {
		tree_level := pop(&stack)
		node1, node2 := tree_level[0], tree_level[1]

		if node1 == nil && node2 == nil do continue
		if node1 != nil && node2 == nil || node1 == nil && node2 != nil || node1.val != node2.val do return false

		append(
			&stack,
			[2]^Tree_Node{node1.left, node2.left},
			[2]^Tree_Node{node1.right, node2.right},
		)
	}
	return true
}
