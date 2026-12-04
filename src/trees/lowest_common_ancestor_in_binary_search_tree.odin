package trees

// Time complexity: O(h) | Space complexity: O(1)

find_lowest_common_ancestor :: proc(root, p, q: ^Tree_Node) -> ^Tree_Node {
	curr := root
	for curr != nil {
		if p.val > curr.val && q.val > curr.val {
			curr = curr.right
		} else if p.val < curr.val && q.val < curr.val {
			curr = curr.left
		} else {
			return curr
		}
	}
	return nil
}
