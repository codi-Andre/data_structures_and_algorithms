package trees

// Time complexity: O(n) | Space complexity: O(n)

invert_binary_tree :: proc(root: ^Tree_Node) -> ^Tree_Node {
	if root == nil do return nil
	stack := make([dynamic]^Tree_Node)
	defer delete(stack)
	append(&stack, root)

	for len(stack) > 0 {
		node := pop(&stack)
		node.left, node.right = node.right, node.left
		if node.left != nil do append(&stack, node.left)
		if node.right != nil do append(&stack, node.right)
	}
	return root
}
