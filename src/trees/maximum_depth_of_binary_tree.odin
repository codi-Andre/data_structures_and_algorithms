package trees

// Time complexity: O(n) | Space complexity: O(n)

maximum_depth_of_binary_tree :: proc(root: ^Tree_Node) -> (max_depth: int) {
	Tree_Level :: struct {
		node:  ^Tree_Node,
		depth: int,
	}

	if root == nil do return
	stack := make([dynamic]Tree_Level)
	defer delete(stack)

	append(&stack, {root, 1})
	for len(stack) > 0 {
		tree_level := pop(&stack)
		if tree_level.node != nil {
			max_depth = max(max_depth, tree_level.depth)
			append(&stack, {tree_level.node.left, tree_level.depth + 1})
			append(&stack, {tree_level.node.right, tree_level.depth + 1})
		}
	}
	return
}
