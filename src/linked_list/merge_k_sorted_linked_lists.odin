package linked_list

// Time complexity: O(n log k) | Space complexity: O(k)

merge_k_sorted_linked_lists :: proc(lists: []^List_Node) -> ^List_Node {
	if len(lists) == 0 do return nil
	lists, merged_lists := lists, make([dynamic]^List_Node, 0, len(lists) / 2)
	defer delete(merged_lists)

	for len(lists) > 1 {
		clear(&merged_lists)
		for i := 0; i < len(lists); i += 2 {
			l1 := lists[i]
			l2 := i + 1 < len(lists) ? lists[i + 1] : nil
			append(&merged_lists, merge_two_sorted_linked_lists(l1, l2))
		}
		lists = merged_lists[:]
	}
	return lists[0]
}
