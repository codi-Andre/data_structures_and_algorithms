package linked_list

// Time complexity: O(n) | Space complexity: O(1)

reverse_nodes_in_k_group :: proc(head: ^List_Node, k: int) -> ^List_Node {
	dummy := List_Node {
		next = head,
	}
	prev_group := &dummy
	get_kth :: proc(curr: ^List_Node, k: int) -> ^List_Node {
		curr, k := curr, k
		for curr != nil && k > 0 {
			curr = curr.next
			k -= 1
		}
		return curr
	}

	// If k == 0, get_kth(prev_group, k) will return a reference to dummy instead of head
	for true && k > 0 {
		kth := get_kth(prev_group, k)
		if kth == nil do break

		next_group := kth.next
		prev, curr := kth.next, prev_group.next
		for curr != next_group {
			temp := curr.next
			curr.next = prev
			prev = curr
			curr = temp
		}
		temp := prev_group.next
		prev_group.next = kth
		prev_group = temp
	}
	return dummy.next
}
