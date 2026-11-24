package linked_list

// Time complexity: O(max(m + n)) | Space complexity: O(max(m + n))

add_two_numbers :: proc(
	l1, l2: ^List_Node($T),
	allocator := context.allocator,
	loc := #caller_location,
) -> ^List_Node(T) {
	l1, l2 := l1, l2
	head := List_Node(T){}
	curr := &head
	carry := 0

	for l1 != nil || l2 != nil || carry != 0 {
		v1, v2 := 0, 0
		curr.next = new(List_Node(T), allocator, loc)

		if l1 != nil {
			v1 = l1.val
			l1 = l1.next
		}
		if l2 != nil {
			v2 = l2.val
			l2 = l2.next
		}
		val := v1 + v2 + carry
		carry = val / 10

		curr = curr.next
		curr.val = val % 10
	}
	return head.next
}
