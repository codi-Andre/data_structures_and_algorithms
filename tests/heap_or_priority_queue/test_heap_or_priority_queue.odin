package test_heap_or_priority_queue

import "../../src/heap_or_priority_queue"
import "core:testing"
import "core:time"

@(test)
test_kth_largest_element_in_a_stream :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	kl: heap_or_priority_queue.Kth_Largest
	defer heap_or_priority_queue.destroy(&kl)

	heap_or_priority_queue.init(&kl, 3, {1, 2, 3, 3})
	testing.expect_value(t, heap_or_priority_queue.add(&kl, 3), 3)
	testing.expect_value(t, heap_or_priority_queue.add(&kl, 5), 3)
	testing.expect_value(t, heap_or_priority_queue.add(&kl, 6), 3)
	testing.expect_value(t, heap_or_priority_queue.add(&kl, 7), 5)
	testing.expect_value(t, heap_or_priority_queue.add(&kl, 8), 6)
}

@(test)
test_last_stone_weight :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	testing.expect_value(t, heap_or_priority_queue.last_stone_weight({2, 3, 6, 2, 4}), 1)
	testing.expect_value(t, heap_or_priority_queue.last_stone_weight({1, 2}), 1)
	testing.expect_value(t, heap_or_priority_queue.last_stone_weight({1, 3}), 2)
}
