package linked_list

// Time complexity: O(n) | Space complexity: O(n)

build_linked_list :: proc(
	values: []int,
	allocator := context.allocator,
	loc := #caller_location,
) -> [dynamic]^List_Node {
	list := make([dynamic]^List_Node, len(values), allocator, loc)
	dummy: ^List_Node

	#reverse for val, i in values {
		node := new(List_Node, allocator, loc)
		node.val = val
		node.next = dummy
		dummy = node
		list[i] = node
	}
	return list
}
