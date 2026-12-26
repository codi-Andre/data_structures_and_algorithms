package backtracking

import "core:slice"

// Time complexity: O (n * 2^n) | Space complexity: O (2^n)

subsets :: proc(
	nums: []int,
	allocator := context.allocator,
	loc := #caller_location,
) -> [dynamic][dynamic]int {
	sets := make([dynamic][dynamic]int, 1, allocator, loc)

	for num in nums {
		n := len(sets)
		for i := 0; i < n; i += 1 {
			new_set := slice.clone_to_dynamic(sets[i][:], allocator, loc)
			append(&new_set, num)
			append(&sets, new_set)
		}
	}

	return sets
}
