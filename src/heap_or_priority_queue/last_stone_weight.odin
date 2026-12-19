package heap_or_priority_queue

import pq "core:container/priority_queue"

// Time complexity: O(n log n) | Space complexity: O(n)

last_stone_weight :: proc(stones: []int) -> int {
	q: pq.Priority_Queue(int)
	pq.init(&q, proc(a, b: int) -> bool {return a > b}, pq.default_swap_proc(int))
	defer pq.destroy(&q)

	for stone in stones {
		pq.push(&q, stone)
	}

	for pq.len(q) > 1 {
		stone1, stone2 := pq.pop(&q), pq.pop(&q)
		if stone1 != stone2 do pq.push(&q, stone1 - stone2)
	}
	return pq.len(q) > 0 ? pq.peek(q) : 0
}
