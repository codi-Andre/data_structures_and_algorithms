package linked_list

// Time complexity: O(n) | Space complexity: O(1)

remove_nth_node_from_end_of_list :: proc(head: ^List_Node($T), n: int) -> ^List_Node(T) {
	dummy := List_Node(T) {
		next = head,
	}
	before, after := &dummy, head

	n := n
	for after != nil && n > 0 {
		after = after.next
		n -= 1
	}
	for after != nil {
		before = before.next
		after = after.next
	}
	before.next = before.next.next
	return dummy.next
}
