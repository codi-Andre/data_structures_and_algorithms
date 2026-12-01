package test_trees

import "../../src/trees"
import "core:log"
import vm "core:mem/virtual"
import "core:testing"
import "core:time"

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
test_construct_binary_tree_from_preorder_and_inorder_traversal :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	tree_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&tree_arena)
	defer vm.arena_destroy(&tree_arena)

	root := trees.build_tree({1, 2, 3, 4}, {2, 1, 3, 4}, arena_allocator)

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
test_maximum_depth_of_binary_tree :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	tree_arena: vm.Arena
	arena_allocator := vm.arena_allocator(&tree_arena)
	tree := trees.build_tree({1, 2, 3, 4}, {2, 1, 3, 4}, arena_allocator)
	defer vm.arena_destroy(&tree_arena)

	testing.expect_value(t, trees.maximum_depth_of_binary_tree(tree), 3)
	testing.expect_value(t, trees.maximum_depth_of_binary_tree(nil), 0)
}
