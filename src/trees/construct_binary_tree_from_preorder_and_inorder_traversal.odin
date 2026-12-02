package trees

// Time complexity: O(n) | Space complexity: O(n)

build_tree :: proc(
	preorder, inorder: []int,
	allocator := context.allocator,
	loc := #caller_location,
) -> ^Tree_Node {
	stack := make([dynamic]^Tree_Node, 0, len(preorder), allocator, loc)
	root := new(Tree_Node, allocator, loc)
	root^.val = preorder[0]
	append(&stack, root)

	i, j := 1, 0
	for i < len(preorder) {
		curr := new(Tree_Node, allocator, loc)
		curr^.val = preorder[i]
		parent := stack[len(stack) - 1]

		if parent^.val != inorder[j] {
			parent^.left = curr
		} else {
			for len(stack) > 0 && stack[len(stack) - 1].val == inorder[j] {
				parent = pop(&stack)
				j += 1
			}
			parent^.right = curr
		}
		append(&stack, curr)
		i += 1
	}
	return root
}
