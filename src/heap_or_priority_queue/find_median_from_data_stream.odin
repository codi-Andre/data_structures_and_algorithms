package heap_or_priority_queue

import pq "core:container/priority_queue"

// Time complexity: O(m ∗ log n) | Space complexity: O(n)

Median_Finder :: struct {
	large: pq.Priority_Queue(int),
	small: pq.Priority_Queue(int),
}

init_median_finder :: proc(mf: ^Median_Finder) {
	pq.init(&mf.large, proc(a, b: int) -> bool {return a > b}, pq.default_swap_proc(int))
	pq.init(&mf.small, proc(a, b: int) -> bool {return a < b}, pq.default_swap_proc(int))
}

destroy_median_finder :: proc(mf: ^Median_Finder) {
	pq.destroy(&mf.large)
	pq.destroy(&mf.small)
}

add_num :: proc(mf: ^Median_Finder, num: int) {
	if pq.len(mf.large) > 0 {
		if num > pq.peek(mf.large) {
			pq.push(&mf.large, num)
		} else {
			pq.push(&mf.small, num)
		}
	} else {
		pq.push(&mf.small, num)
	}

	if pq.len(mf.small) > pq.len(mf.large) + 1 {
		pq.push(&mf.large, pq.pop(&mf.small))
	}
	if pq.len(mf.large) > pq.len(mf.small) + 1 {
		pq.push(&mf.small, pq.pop(&mf.large))
	}
}

find_median :: proc(mf: ^Median_Finder) -> f64 {
	if pq.len(mf.small) > pq.len(mf.large) {
		return f64(pq.peek(mf.small))
	}
	if pq.len(mf.large) > pq.len(mf.small) {
		return f64(pq.peek(mf.large))
	}
	return f64(pq.peek(mf.small) + pq.peek(mf.large)) / 2.0
}
