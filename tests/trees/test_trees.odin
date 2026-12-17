package test_trees

import "../../src/trees"
import "core:log"
import "core:slice"
import "core:testing"
import "core:time"

@(test)
test_construct_binary_tree_from_preorder_and_inorder_traversal :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	root := trees.build_tree({1, 2, 3, 4}, {2, 1, 3, 4}, context.temp_allocator)

	testing.expect(t, root != nil, "Expect root to not be nil")
	testing.expect_value(t, root.val, 1)

	testing.expect(t, root.left != nil, "Expect root.left to not be nil")
	testing.expect_value(t, root.left.val, 2)

	testing.expect(t, root.left.left == nil, "Expect left.left to be nil")
	testing.expect(t, root.left.right == nil, "Expect left.right to be nil")

	testing.expect(t, root.right != nil, "Expect root.right to not be nil")
	testing.expect_value(t, root.right.val, 3)

	testing.expect(t, root.right.left == nil, "Expect right.left to be nil")

	testing.expect(t, root.right.right != nil, "Expect right.right to not be nil")
	testing.expect_value(t, root.right.right.val, 4)

	testing.expect(t, root.right.right.left == nil, "Expect node4.left to be nil")
	testing.expect(t, root.right.right.right == nil, "Expect node4.right to be nil")
}

@(test)
test_same_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)
	tree1 := trees.Tree_Node {
		val   = 1,
		left  = &trees.Tree_Node{val = 2},
		right = &trees.Tree_Node{val = 3},
	}
	tree2 := trees.Tree_Node {
		val   = 1,
		left  = &trees.Tree_Node{val = 2},
		right = &trees.Tree_Node{val = 3},
	}
	testing.expect_value(t, trees.is_same_tree(&tree1, &tree2), true)

	tree2.left, tree2.right = tree2.right, tree2.left
	testing.expect_value(t, trees.is_same_tree(&tree1, &tree2), false)

	tree1 = {
		val  = 4,
		left = &trees.Tree_Node{val = 7},
	}
	tree2 = {
		val   = 4,
		right = &trees.Tree_Node{val = 7},
	}
	testing.expect_value(t, trees.is_same_tree(&tree1, &tree2), false)
}

@(test)
test_invert_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 4, 5, 3, 6, 7}, {4, 2, 5, 1, 6, 3, 7}, context.temp_allocator)
	expected_tree1 := trees.build_tree(
		{1, 3, 7, 6, 2, 5, 4},
		{7, 3, 6, 1, 5, 2, 4},
		context.temp_allocator,
	)
	tree2 := trees.build_tree({3, 2, 1}, {2, 3, 1}, context.temp_allocator)
	expected_tree2 := trees.build_tree({3, 1, 2}, {1, 3, 2}, context.temp_allocator)

	trees.invert_binary_tree(tree1)
	testing.expect(t, trees.is_same_tree(tree1, expected_tree1), "Expect tree1 to be inverted")

	trees.invert_binary_tree(tree2)
	testing.expect(t, trees.is_same_tree(tree2, expected_tree2), "Expect tree2 to be inverted")
}

@(test)
test_maximum_depth_of_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree := trees.build_tree({1, 2, 3, 4}, {2, 1, 3, 4}, context.temp_allocator)

	testing.expect_value(t, trees.maximum_depth_of_binary_tree(tree), 3)
	testing.expect_value(t, trees.maximum_depth_of_binary_tree(nil), 0)
}

@(test)
test_diameter_of_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 3, 5, 4}, {5, 3, 2, 4, 1}, context.temp_allocator)
	tree2 := trees.build_tree({1, 2, 3}, {2, 1, 3}, context.temp_allocator)

	testing.expect_value(t, trees.diameter_of_binary_tree(tree1), 3)
	testing.expect_value(t, trees.diameter_of_binary_tree(tree2), 2)
}

@(test)
test_balanced_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 3, 4}, {2, 1, 4, 3}, context.temp_allocator)
	tree2 := trees.build_tree({1, 2, 3, 4, 5}, {2, 1, 5, 4, 3}, context.temp_allocator)

	testing.expect_value(t, trees.is_balanced(tree1), true)
	testing.expect_value(t, trees.is_balanced(tree2), false)
	testing.expect_value(t, trees.is_balanced(nil), true)
}

@(test)
test_subtree_of_another_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 4, 5, 3}, {4, 2, 5, 1, 3}, context.temp_allocator)
	tree2 := trees.build_tree({1, 2, 4, 6, 5, 3}, {6, 4, 2, 5, 1, 3}, context.temp_allocator)
	subtree := trees.build_tree({2, 4, 5}, {4, 2, 5}, context.temp_allocator)

	testing.expect_value(t, trees.is_subtree(tree1, subtree), true)
	testing.expect_value(t, trees.is_subtree(tree2, subtree), false)
}

@(test)
test_lowest_common_ancestor_in_binary_search_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree := trees.build_tree(
		{5, 3, 1, 2, 4, 8, 7, 9},
		{2, 1, 3, 4, 5, 7, 8, 9},
		context.temp_allocator,
	)
	expected_lca1 := tree
	expected_lca2 := tree.left

	testing.expect_value(
		t,
		trees.find_lowest_common_ancestor(tree, tree.left, tree.right),
		expected_lca1,
	)
	testing.expect_value(
		t,
		trees.find_lowest_common_ancestor(tree, tree.left, tree.left.right),
		expected_lca2,
	)
}

@(test)
test_binary_tree_level_order_traversal :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 4, 5, 3, 6, 7}, {4, 2, 5, 1, 6, 3, 7}, context.temp_allocator)
	tree2 := &trees.Tree_Node{val = 1}
	output1 := trees.level_order_traversal(tree1, context.temp_allocator)
	output2 := trees.level_order_traversal(tree2, context.temp_allocator)
	output3 := trees.level_order_traversal(nil)

	testing.expect_value(t, len(output1), 3)
	testing.expect_value(t, len(output2), 1)
	testing.expect_value(t, len(output3), 0)

	testing.expect(t, slice.equal(output1[0][:], {1}), "Expect first array to have val: 1")
	testing.expect(t, slice.equal(output1[1][:], {2, 3}), "Expect second array to have vals: 2, 3")
	testing.expect(
		t,
		slice.equal(output1[2][:], {4, 5, 6, 7}),
		"Expect third array to have vals: 4, 5, 6, 7",
	)
	testing.expect_value(t, output2[0][0], 1)
}

@(test)
test_binary_tree_right_side_view :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 4, 3, 5}, {2, 4, 1, 3, 5}, context.temp_allocator)
	tree2 := trees.build_tree({1, 2, 4, 5, 3}, {5, 4, 2, 1, 3}, context.temp_allocator)
	tree3 := trees.build_tree({1, 2}, {1, 2}, context.temp_allocator)

	right_view1 := trees.right_side_view(tree1, context.temp_allocator)
	right_view2 := trees.right_side_view(tree2, context.temp_allocator)
	right_view3 := trees.right_side_view(tree3, context.temp_allocator)
	right_view4 := trees.right_side_view(nil)

	testing.expect(
		t,
		slice.equal(right_view1[:], {1, 3, 5}),
		"Expect right side view to be: 1, 3, 5.",
	)
	testing.expect(
		t,
		slice.equal(right_view2[:], {1, 3, 4, 5}),
		"Expect right side view to be: 1, 3, 4, 5.",
	)
	testing.expect(t, slice.equal(right_view3[:], {1, 2}), "Expect right side view to be: 1, 2.")
	testing.expect(t, slice.equal(right_view4[:], {}), "Expect right side view to be empty.")
}

@(test)
test_count_good_nodes_in_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({2, 1, 3, 1, 1, 5}, {3, 1, 2, 1, 1, 5}, context.temp_allocator)
	tree2 := trees.build_tree({1, 2, 3, 4, -1}, {3, 2, 4, 1, -1}, context.temp_allocator)

	testing.expect_value(t, trees.count_good_nodes(tree1), 3)
	testing.expect_value(t, trees.count_good_nodes(tree2), 4)
}

@(test)
test_valid_binary_search_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({2, 1, 3}, {1, 2, 3}, context.temp_allocator)
	tree2 := trees.build_tree({1, 2, 3}, {2, 1, 3}, context.temp_allocator)

	testing.expect_value(t, trees.is_valid_binary_search_tree(tree1), true)
	testing.expect_value(t, trees.is_valid_binary_search_tree(tree2), false)
}

@(test)
test_kth_smallest_integer_in_bst :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({2, 1, 3}, {1, 2, 3}, context.temp_allocator)
	tree2 := trees.build_tree({4, 3, 2, 5}, {2, 3, 4, 5}, context.temp_allocator)

	testing.expect_value(t, trees.kth_smallest_integer_in_bst(tree1, 1), 1)
	testing.expect_value(t, trees.kth_smallest_integer_in_bst(tree2, 4), 5)
}

@(test)
test_binary_tree_maximum_path_sum :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 3}, {2, 1, 3}, context.temp_allocator)
	tree2 := trees.build_tree(
		{-15, 10, 20, 15, -5, 5},
		{10, -15, -5, 15, 20, 5},
		context.temp_allocator,
	)

	testing.expect_value(t, trees.binary_tree_maximum_path_sum(tree1), 6)
	testing.expect_value(t, trees.binary_tree_maximum_path_sum(tree2), 40)
	testing.expect_value(t, trees.binary_tree_maximum_path_sum(&trees.Tree_Node{val = 20}), 20)
}

@(test)
test_serialize_and_deserialize_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	defer free_all(context.temp_allocator)
	tree1 := trees.build_tree({1, 2, 3, 4, 5}, {2, 1, 4, 3, 5}, context.temp_allocator)

	serialized_tree1 := trees.serialize_and_deserialize_binary_tree(tree1, context.temp_allocator)
	deserialize_tree1 := trees.serialize_and_deserialize_binary_tree(
		serialized_tree1,
		context.temp_allocator,
	)

	testing.expect_value(t, serialized_tree1, "1,2,3,N,N,4,5,N,N,N,N")
	testing.expect_value(
		t,
		trees.serialize_and_deserialize_binary_tree(nil, context.temp_allocator),
		"N",
	)

	testing.expect(
		t,
		trees.is_same_tree(tree1, deserialize_tree1),
		"Expect deserialize tree to have the same values as the original tree.",
	)
	testing.expect_value(t, trees.serialize_and_deserialize_binary_tree("N"), nil)
}
