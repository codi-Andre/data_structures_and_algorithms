package heap_or_priority_queue

import "core:container/priority_queue"

// Time complexity: O((n+m)log(k+1)) | Space complexity: O(k)

Kth_Largest :: struct {
	pq: priority_queue.Priority_Queue(int),
	k:  int,
}

init :: proc(kl: ^Kth_Largest, $K: int, nums: []int) {
	priority_queue.init(
		&kl.pq,
		less = proc(a, b: int) -> bool {return a < b},
		swap = priority_queue.default_swap_proc(int),
		capacity = K + 1,
	)
	kl.k = K

	for num in nums {
		priority_queue.push(&kl.pq, num)
		if priority_queue.len(kl.pq) > kl.k do priority_queue.pop(&kl.pq)
	}
}

destroy :: proc(kl: ^Kth_Largest) {
	priority_queue.destroy(&kl.pq)
}

add :: proc(kl: ^Kth_Largest, val: int) -> int {
	priority_queue.push(&kl.pq, val)
	if priority_queue.len(kl.pq) > kl.k do priority_queue.pop(&kl.pq)
	return priority_queue.peek(kl.pq)
}
