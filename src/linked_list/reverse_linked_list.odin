package linked_list

// Time complexity: O(n) | Space complexity: O(1)

reverse_list :: proc(head: ^List_Node) -> (tail: ^List_Node) {
	head := head
	for head != nil {
		node := head.next
		head.next = tail
		tail = head
		head = node
	}
	return
}
