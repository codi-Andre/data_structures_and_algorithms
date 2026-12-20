package heap_or_priority_queue

import pq "core:container/priority_queue"

// Time complexity: O(n log k) | Space complexity: O(k)

k_closest_points_to_origin :: proc(
	points: [][2]int,
	$K: int,
	allocator := context.allocator,
	loc := #caller_location,
) -> [dynamic][2]int {
	q: pq.Priority_Queue([3]int)
	pq.init(&q, proc(a, b: [3]int) -> bool {return a[2] > b[2]}, pq.default_swap_proc([3]int), K)
	defer pq.destroy(&q)

	for point in points {
		pq.push(&q, {point.x, point.y, point.x * point.x + point.y * point.y})
		if pq.len(q) > K do pq.pop(&q)
	}

	closest_points := make([dynamic][2]int, 0, K, allocator, loc)
	for pq.len(q) > 0 {
		append(&closest_points, pq.pop(&q).xy)
	}
	return closest_points
}
