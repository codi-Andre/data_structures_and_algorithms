package heap_or_priority_queue

import pq "core:container/priority_queue"

// Time complexity: O(n log k) | Space complexity: O(k)

find_kth_largest_element_in_an_array :: proc(nums: []int, k: int) -> int {
	q: pq.Priority_Queue(int)
	pq.init(
		pq = &q,
		less = proc(a, b: int) -> bool {return a < b},
		swap = pq.default_swap_proc(int),
		capacity = k,
	)
	defer pq.destroy(&q)

	for num in nums {
		pq.push(&q, num)
		if pq.len(q) > k do pq.pop(&q)
	}
	return pq.peek(q)
}
