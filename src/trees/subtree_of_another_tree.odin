package trees

// Time complexity: (m * n) | Space complexity: (m + n)

is_subtree :: proc(root, sub_root: ^Tree_Node) -> bool {
	stack := make([dynamic]^Tree_Node)
	defer delete(stack)
	append(&stack, root)

	for len(stack) > 0 {
		node := pop(&stack)
		if node != nil && node.val == sub_root.val {
			if is_same_tree(node, sub_root) do return true
		}
		if node.left != nil do append(&stack, node.left)
		if node.right != nil do append(&stack, node.right)
	}
	return false
}
