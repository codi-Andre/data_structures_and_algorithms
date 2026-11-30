package test_linked_list

import "../../src/linked_list"
import "core:log"
import vm "core:mem/virtual"
import "core:testing"
import "core:time"

@(test)
test_list_node :: proc(t: ^testing.T) {
	list: [4]linked_list.List_Node
	dummy: ^linked_list.List_Node

	for &node, i in list {
		node.val = i
		node.next = dummy
		dummy = &node
	}

	testing.set_fail_timeout(t, 5 * time.Second)

	testing.expect_value(t, list[0].val, 0)
	testing.expect_value(t, list[0].next, nil)

	testing.expect_value(t, list[1].val, 1)
	testing.expect_value(t, list[1].next, &list[0])

	testing.expect_value(t, list[2].val, 2)
	testing.expect_value(t, list[2].next, &list[1])

	testing.expect_value(t, list[3].val, 3)
	testing.expect_value(t, list[3].next, &list[2])
}

@(test)
test_build_linked_list :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	list := linked_list.build_linked_list({0, 1, 2, 3})
	defer {
		for node in list {
			free(node)
		}
		delete(list)
	}

	matches := 0
	head := list[0]
	for head != nil {
		if head.val == list[matches].val && head.next == list[matches].next {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, len(list), 4)
	testing.expect_value(t, matches, 4)
}

@(test)
test_reverse_linked_list :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	list := linked_list.build_linked_list({0, 1, 2, 3})
	defer {
		for node in list {
			free(node)
		}
		delete(list)
	}

	testing.expect_value(t, list[0].next, list[1])
	testing.expect_value(t, list[1].next, list[2])
	testing.expect_value(t, list[2].next, list[3])
	testing.expect_value(t, list[3].next, nil)

	reversed_list := linked_list.reverse_list(list[0])

	testing.expect_value(t, list[3].next, list[2])
	testing.expect_value(t, list[2].next, list[1])
	testing.expect_value(t, list[1].next, list[0])
	testing.expect_value(t, list[0].next, nil)
}

@(test)
test_merge_two_sorted_linked_lists :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	nodes := [dynamic; 6]linked_list.List_Node {
		{val = 1, next = nil},
		{val = 1, next = nil},
		{val = 2, next = nil},
		{val = 3, next = nil},
		{val = 4, next = nil},
		{val = 5, next = nil},
	}
	list1: ^linked_list.List_Node
	list2: ^linked_list.List_Node

	#reverse for &node, i in nodes {
		if i % 2 == 0 {
			node.next = list1
			list1 = &node
		} else {
			node.next = list2
			list2 = &node
		}
	}

	matches := 0
	head := linked_list.merge_two_sorted_linked_lists(list1, list2)
	for head != nil {
		if head.val == nodes[matches].val && head.next == nodes[matches].next {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(nodes))

	clear(&nodes)
	nodes = {{val = 1, next = nil}, {val = 2, next = nil}}
	list1 = nil
	list2 = &nodes[0]
	list2.next = &nodes[1]

	matches = 0
	head = linked_list.merge_two_sorted_linked_lists(list1, list2)
	for head != nil {
		if head.val == nodes[matches].val && head.next == nodes[matches].next {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(nodes))
}

@(test)
test_linked_list_cycle_detection :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	list1 := linked_list.build_linked_list({1, 2, 3, 4})
	list2 := linked_list.build_linked_list({1, 2})
	defer {
		for node in list1 {
			free(node)
		}
		delete(list1)
		for node in list2 {
			free(node)
		}
		delete(list2)
	}
	list1[3].next = list1[1]

	testing.expect(t, linked_list.has_cycle(list1[0]) == true, "Expect linked list to have cycle")
	testing.expect(
		t,
		linked_list.has_cycle(list2[0]) == false,
		"Expect linked list to not have cycle",
	)
}

@(test)
test_reorder_linked_list :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	lists_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&lists_arena)
	list1 := linked_list.build_linked_list({0, 1, 2, 3, 4, 5, 6}, arena_allocator)
	list2 := linked_list.build_linked_list({2, 4, 6, 8}, arena_allocator)
	list3 := linked_list.build_linked_list({2, 4, 6, 8, 10}, arena_allocator)
	defer vm.arena_destroy(&lists_arena)

	linked_list.reorder_list(list1[0])
	linked_list.reorder_list(list2[0])
	linked_list.reorder_list(list3[0])

	matches := 0
	head := list1[0]
	values := [dynamic; 7]int{0, 6, 1, 5, 2, 4, 3}
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(values))

	clear(&values)
	matches = 0
	head = list2[0]
	values = {2, 8, 4, 6}
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(values))

	clear(&values)
	matches = 0
	head = list3[0]
	values = {2, 10, 4, 8, 6}
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(values))
}

@(test)
test_remove_nth_node_from_end_of_list :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	linked_list_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&linked_list_arena)
	list1 := linked_list.build_linked_list({1, 2, 3, 4}, arena_allocator)
	list2 := linked_list.build_linked_list({5}, arena_allocator)
	list3 := linked_list.build_linked_list({1, 2}, arena_allocator)
	defer vm.arena_destroy(&linked_list_arena)

	matches, length := 0, 0
	values := [dynamic; 3]int{1, 2, 4}
	head := linked_list.remove_nth_node_from_end_of_list(list1[0], 2)
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
		length += 1
	}
	testing.expect_value(t, matches, len(values))
	testing.expect_value(t, length, len(values))

	head = linked_list.remove_nth_node_from_end_of_list(list2[0], 1)
	testing.expect_value(t, head, nil)

	clear(&values)
	matches, length = 0, 0
	values = {2}
	head = linked_list.remove_nth_node_from_end_of_list(list3[0], 2)
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
		length += 1
	}
	testing.expect_value(t, matches, len(values))
	testing.expect_value(t, length, len(values))
}

@(test)
test_add_two_numbers :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	linked_list_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&linked_list_arena)
	defer vm.arena_destroy(&linked_list_arena)

	list1 := linked_list.build_linked_list({1, 2, 3}, arena_allocator)
	list2 := linked_list.build_linked_list({4, 5, 6}, arena_allocator)
	list3 := linked_list.build_linked_list({9}, arena_allocator)
	list4 := linked_list.build_linked_list({9}, arena_allocator)

	matches := 0
	values := [dynamic; 3]int{5, 7, 9}
	head := linked_list.add_two_numbers(list1[0], list2[0], arena_allocator)
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(values))

	clear(&values)
	matches = 0
	values = {8, 1}
	head = linked_list.add_two_numbers(list3[0], list4[0], arena_allocator)
	for head != nil {
		if head.val == values[matches] {
			matches += 1
		}
		head = head.next
	}
	testing.expect_value(t, matches, len(values))
}

@(test)
test_find_the_duplicate_number :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	testing.expect_value(t, linked_list.find_the_duplicate_number({1, 2, 3, 2, 2}), 2)
	testing.expect_value(t, linked_list.find_the_duplicate_number({1, 2, 3, 4, 4}), 4)
}

@(test)
test_copy_linked_list_with_random_pointer :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	linked_list_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&linked_list_arena)
	defer vm.arena_destroy(&linked_list_arena)

	list1 := linked_list.build_linked_list({3, 7, 4, 5}, arena_allocator)
	list2 := linked_list.build_linked_list({1, 2, 3}, arena_allocator)

	list1[1].random = list1[3]
	list1[2].random = list1[0]
	list1[3].random = list1[1]

	list2[1].random = list2[2]
	list2[2].random = list2[2]

	equal_vals, equal_randoms, length := 0, 0, 0
	head := linked_list.copy_linked_list_with_random_pointer(list1[0], arena_allocator)
	for head != nil {
		if head.val == list1[length].val {
			equal_vals += 1
		}

		if head.random != nil &&
		   list1[length].random != nil &&
		   head.random.val == list1[length].random.val &&
		   head.random != list1[length].random {
			equal_randoms += 1
		}

		if head.random == nil && list1[length].random == nil do equal_randoms += 1
		head = head.next
		length += 1
	}
	testing.expect_value(t, equal_vals, len(list1))
	testing.expect_value(t, equal_randoms, len(list1))
	testing.expect_value(t, length, len(list1))

	equal_vals, equal_randoms, length = 0, 0, 0
	head = linked_list.copy_linked_list_with_random_pointer(list2[0], arena_allocator)
	for head != nil {
		if head.val == list2[length].val {
			equal_vals += 1
		}

		if head.random != nil &&
		   list2[length].random != nil &&
		   head.random.val == list2[length].random.val &&
		   head.random != list2[length].random {
			equal_randoms += 1
		}

		if head.random == nil && list2[length].random == nil do equal_randoms += 1
		head = head.next
		length += 1
	}
	testing.expect_value(t, equal_vals, len(list2))
	testing.expect_value(t, equal_randoms, len(list2))
	testing.expect_value(t, length, len(list2))
}

@(test)
test_lru_cache :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	linked_list_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&linked_list_arena)
	defer vm.arena_destroy(&linked_list_arena)

	lru_cache: linked_list.LRU_Cache
	linked_list.lru_cache_init(&lru_cache, 2, arena_allocator)
	linked_list.lru_cache_put(&lru_cache, 1, 10, arena_allocator)

	testing.expect_value(t, linked_list.lru_cache_get(&lru_cache, 1), 10)

	linked_list.lru_cache_put(&lru_cache, 2, 20, arena_allocator)
	linked_list.lru_cache_put(&lru_cache, 3, 30, arena_allocator)

	testing.expect_value(t, linked_list.lru_cache_get(&lru_cache, 2), 20)
	testing.expect_value(t, linked_list.lru_cache_get(&lru_cache, 1), -1)
}

@(test)
test_merge_k_sorted_linked_lists :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	linked_list_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&linked_list_arena)
	defer vm.arena_destroy(&linked_list_arena)

	list1, list2, list3 :=
		linked_list.build_linked_list({1, 2, 4}, arena_allocator),
		linked_list.build_linked_list({1, 3, 5}, arena_allocator),
		linked_list.build_linked_list({3, 6}, arena_allocator)

	matches, length := 0, 0
	values := [?]int{1, 1, 2, 3, 3, 4, 5, 6}
	head := linked_list.merge_k_sorted_linked_lists({list1[0], list2[0], list3[0]})
	for head != nil {
		if head.val == values[length] do matches += 1
		length += 1
		head = head.next
	}

	testing.expect_value(t, matches, len(values))
	testing.expect_value(t, length, len(values))

	testing.expect(
		t,
		linked_list.merge_k_sorted_linked_lists({}) == nil,
		"Expect a empty slice to return nil",
	)
	testing.expect(
		t,
		linked_list.merge_k_sorted_linked_lists({nil}) == nil,
		"Expect a nil pointer to return nil",
	)
}

@(test)
test_reverse_nodes_in_k_group :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	linked_list_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&linked_list_arena)
	defer vm.arena_destroy(&linked_list_arena)

	list1 := linked_list.build_linked_list({1, 2, 3, 4, 5, 6}, arena_allocator)
	list2 := linked_list.build_linked_list({1, 2, 3, 4, 5}, arena_allocator)

	matches, length := 0, 0
	values := [dynamic; 6]int{3, 2, 1, 6, 5, 4}
	head := linked_list.reverse_nodes_in_k_group(list1[0], 3)
	for head != nil {
		if head.val == values[length] do matches += 1
		length += 1
		head = head.next
	}
	testing.expect_value(t, matches, len(values))
	testing.expect_value(t, length, len(values))

	clear(&values)
	matches, length = 0, 0
	values = {3, 2, 1, 4, 5}
	head = linked_list.reverse_nodes_in_k_group(list2[0], 3)
	for head != nil {
		if head.val == values[length] do matches += 1
		length += 1
		head = head.next
	}
	testing.expect_value(t, matches, len(values))
	testing.expect_value(t, length, len(values))
}
