package trees

// Time complexity: O(n) | Space complexity: O(1)

kth_smallest_integer_in_bst :: proc(root: ^Tree_Node, k: int) -> int {
	curr, k := root, k

	for curr != nil {
		if curr.left == nil {
			k -= 1
			if k == 0 do return curr.val
			curr = curr.right
		} else {
			pred := curr.left
			for pred.right != nil && pred.right != curr do pred = pred.right

			if pred.right == nil {
				pred.right = curr
				curr = curr.left
			} else {
				pred.right = nil
				k -= 1
				if k == 0 do return curr.val
				curr = curr.right
			}
		}
	}
	return -1
}
