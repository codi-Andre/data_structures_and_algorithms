# Data structures, algorithms and their big O with Odin

**The goal** of this repository is to learn and practice data structures and algorithms, as well as their Big O notation complexity, using the [Odin programming language](https://odin-lang.org).

The **problems** are organized in a logical way to facilitate understanding, and this was done by **Navi** in his [NeetCode site](https://neetcode.io), I used his structure in this project to help me learn Odin too.

## Project structure

These problems are in the `problems.md` files separated by their respective data structure or algorithm.

```
data_structures_and_algorithms/
│
├── src/
│   ├── main.odin
│   │
│   ├── arrays_and_hashing/
│   │   ├── contains_duplicate.odin
│   │   ├── encode_and_decode_strings.odin
│   │   ├── group_anagrams.odin
│   │   ├── longest_consecutive_sequence.odin
│   │   ├── products_of_array_except_self.odin
│   │   ├── top_k_frequent_elements.odin
│   │   ├── two_sum.odin
│   │   ├── valid_anagram.odin
│   │   ├── valid_sudoku.odin
│   │   └── problems.md
│   │
│   ├── two_pointers/
│   │   ├── container_with_most_water.odin
│   │   ├── three_sum.odin
│   │   ├── trapping_rain_water.odin
│   │   ├── two_sum_2.odin
│   │   ├── valid_palindrome.odin
│   │   └── problems.md
│   │
│   ├── sliding_window/
│   │   ├── best_time_to_buy_and_sell_stocks.odin
│   │   ├── longest_repeating_character_replacement.odin
│   │   ├── longest_substring_without_repeating_characters.odin
│   │   ├── minimum_window_substring.odin
│   │   ├── permutation_in_string.odin
│   │   ├── sliding_window_maximum.odin
│   │   └── problems.md
│   │
│   ├── stack/
│   │   ├── car_fleet.odin
│   │   ├── daily_temperatures.odin
│   │   ├── evaluate_reverse_polish_notation.odin
│   │   ├── largest_rectangle_in_histogram.odin
│   │   ├── min_stack.odin
│   │   ├── valid_parenthesis.odin
│   │   └── problems.md
│   │
│   ├── binary_search/
│   │   ├── binary_search.odin
│   │   ├── find_minimum_in_rotated_sorted_array.odin
│   │   ├── koko_eating_bananas.odin
│   │   ├── median_of_two_sorted_arrays.odin
│   │   ├── search_a_2d_matrix.odin
│   │   ├── search_in_rotated_sorted_array.odin
│   │   ├── time_based_key_value_store.odin
│   │   └── problems.md
│   │
│   ├── linked_list/
│   │   ├── add_two_numbers.odin
│   │   ├── copy_linked_list_with_random_pointer.odin
│   │   ├── find_the_duplicate_number.odin
│   │   ├── linked_list_cycle_detection.odin
│   │   ├── lru_cache.odin
│   │   ├── merge_k_sorted_linked_lists.odin
│   │   ├── merge_two_sorted_linked_lists.odin
│   │   ├── remove_nth_node_from_end_of_list.odin
│   │   ├── reorder_linked_list.odin
│   │   ├── reverse_linked_list.odin
│   │   ├── reverse_nodes_in_k_group.odin
│   │   └── problems.md
│   │
│   ├── trees/
│   │   ├── balanced_binary_tree.odin
│   │   ├── binary_tree_level_order_traversal.odin
│   │   ├── binary_tree_maximum_path_sum.odin
│   │   ├── binary_tree_right_side_view.odin
│   │   ├── construct_binary_tree_from_preorder_and_inorder_traversal.odin
│   │   ├── count_good_nodes_in_binary_tree.odin
│   │   ├── diameter_of_binary_tree.odin
│   │   ├── invert_binary_tree.odin
│   │   ├── kth_smallest_integer_in_bst.odin
│   │   ├── lowest_common_ancestor_in_binary_search_tree.odin
│   │   ├── maximum_depth_of_binary_tree.odin
│   │   ├── same_binary_tree.odin
│   │   ├── serialize_and_deserialize_binary_tree.odin
│   │   ├── subtree_of_another_tree.odin
│   │   ├── valid_binary_search_tree.odin
│   │   └── problems.md
│   │
│   ├── heap_or_priority_queue/
│   │   ├── design_twitter.odin
│   │   ├── find_median_from_data_stream.odin
│   │   ├── k_closest_points_to_origin.odin
│   │   ├── kth_largest_element_in_an_array.odin
│   │   ├── kth_largest_element_in_a_stream.odin
│   │   ├── last_stone_weight.odin
│   │   ├── task_scheduler.odin
│   │   └── problems.md
│   │
│   └── backtracking/
│       ├── subsets.odin
│       └── problems.md
│
├── tests/
│   ├── test_arrays_and_hashing.odin
│   ├── test_backtracking.odin
│   ├── test_binary_search.odin
│   ├── test_heap_or_priority_queue.odin
│   ├── test_linked_list.odin
│   ├── test_sliding_window.odin
│   ├── test_stack.odin
│   ├── test_trees.odin
│   └── test_two_pointers.odin
│
├── .gitignore
└── README.md
```

They can be tested by running the command `odin test tests/ --all-packages`.

The problems and files have the same name, but procedures do not, ex.: `1. contains duplicate == contains_duplicate.odin`, but the procedure inside `contains_duplicate.odin` is called `has_duplicate`.

This was done because is better that the procedures names indicate their action.

There are many ways to solve these problems and the tests cases could not catch all the edge cases, but it is still a good way to practice.
