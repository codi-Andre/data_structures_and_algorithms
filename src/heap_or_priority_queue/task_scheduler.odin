package heap_or_priority_queue

import "core:container/priority_queue"
import "core:container/queue"

// Time complexity: O(m) | Space complexity: O(1)

least_interval :: proc(tasks: []string, n: int) -> int {
	q: queue.Queue([2]int)
	queue.init(&q)
	pq: priority_queue.Priority_Queue(int)
	priority_queue.init(
		&pq,
		proc(a, b: int) -> bool {return a > b},
		priority_queue.default_swap_proc(int),
	)
	defer {
		queue.destroy(&q)
		priority_queue.destroy(&pq)
	}

	count := [26]int{}
	for task in tasks {
		count[u8(task[0]) - u8("A"[0])] += 1
	}

	for num in count {
		if num > 0 do priority_queue.push(&pq, num)
	}

	time := 0
	for priority_queue.len(pq) > 0 || queue.len(q) > 0 {
		time += 1
		if priority_queue.len(pq) > 0 {
			remaining_count := priority_queue.pop(&pq) - 1
			if remaining_count > 0 do queue.enqueue(&q, [2]int{remaining_count, time + n})
		}

		if queue.len(q) > 0 && queue.front(&q)[1] == time {
			priority_queue.push(&pq, queue.dequeue(&q)[0])
		}
	}

	return time
}
