package linked_list

// Time complexity: O(n) | Space complexity: O(n)

copy_linked_list_with_random_pointer :: proc(
	head: ^List_Node,
	allocator := context.allocator,
	loc := #caller_location,
) -> ^List_Node {
	l1, l2, new_head: ^List_Node
	if head == nil do return nil

	l1 = head
	for l1 != nil {
		l2 = new(List_Node, allocator)
		l2.val = l1.val
		l2.next = l1.random
		l1.random = l2
		l1 = l1.next
	}

	new_head = head.random
	l1 = head
	for l1 != nil {
		l2 = l1.random
		l2.random = l2.next != nil ? l2.next.random : nil
		l1 = l1.next
	}

	l1 = head
	for l1 != nil {
		l2 = l1.random
		l1.random = l2.next
		l2.next = l1.next != nil ? l1.next.random : nil
		l1 = l1.next
	}
	return new_head
}
