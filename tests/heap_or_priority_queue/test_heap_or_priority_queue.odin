package test_heap_or_priority_queue

import "../../src/heap_or_priority_queue"
import "core:slice"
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

@(test)
test_k_closest_points_to_origin :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	output1 := heap_or_priority_queue.k_closest_points_to_origin({{0, 2}, {2, 2}}, 1)
	output2 := heap_or_priority_queue.k_closest_points_to_origin({{0, 2}, {2, 0}, {2, 2}}, 2)
	output3 := heap_or_priority_queue.k_closest_points_to_origin({{1, 3}, {-2, 2}}, 1)
	defer {
		delete(output1)
		delete(output2)
		delete(output3)
	}

	testing.expect(t, slice.contains(output1[:], [2]int{0, 2}), "Expect output1 to contain {0,2}")
	testing.expect_value(t, len(output1), 1)

	testing.expect(t, slice.contains(output2[:], [2]int{0, 2}), "Expect output2 to contain {0,2}")
	testing.expect(t, slice.contains(output2[:], [2]int{2, 0}), "Expect output2 to contain {2,0}")
	testing.expect_value(t, len(output2), 2)

	testing.expect(
		t,
		slice.contains(output3[:], [2]int{-2, 2}),
		"Expect output3 to contain {-2,2}",
	)
	testing.expect_value(t, len(output3), 1)
}

@(test)
test_kth_largest_element_in_an_array :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	testing.expect_value(
		t,
		heap_or_priority_queue.find_kth_largest_element_in_an_array({2, 3, 1, 5, 4}, 2),
		4,
	)
	testing.expect_value(
		t,
		heap_or_priority_queue.find_kth_largest_element_in_an_array({2, 3, 1, 1, 5, 5, 4}, 3),
		4,
	)
}

@(test)
test_task_scheduler :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	testing.expect_value(t, heap_or_priority_queue.least_interval({"X", "X", "Y", "Y"}, 2), 5)
	testing.expect_value(t, heap_or_priority_queue.least_interval({"A", "A", "A", "B", "C"}, 3), 9)
}


@(test)
test_design_twitter :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	twitter: heap_or_priority_queue.Twitter
	heap_or_priority_queue.init_twitter(&twitter)
	defer heap_or_priority_queue.destroy_twitter(&twitter)

	heap_or_priority_queue.post_tweet(&twitter, 1, 10)
	heap_or_priority_queue.post_tweet(&twitter, 2, 20)
	feed1 := heap_or_priority_queue.get_news_feed(&twitter, 1)
	feed2 := heap_or_priority_queue.get_news_feed(&twitter, 2)

	testing.expect(t, slice.equal(feed1[:], {10}), "Expect feed1 to contain tweet with id 10")
	testing.expect(t, slice.equal(feed2[:], {20}), "Expect feed2 to contain tweet with id 20")

	heap_or_priority_queue.follow(&twitter, 1, 2)
	feed1 = heap_or_priority_queue.get_news_feed(&twitter, 1)
	feed2 = heap_or_priority_queue.get_news_feed(&twitter, 2)

	testing.expect(t, slice.contains(feed1[:], 10), "Expect feed1 to contain tweet with id 10")
	testing.expect(t, slice.contains(feed1[:], 20), "Expect feed1 to contain tweet with id 20")
	testing.expect_value(t, len(feed1), 2)
	testing.expect(t, slice.equal(feed2[:], {20}), "Expect feed2 to contain tweet with id 20")
	testing.expect_value(t, len(feed2), 1)

	heap_or_priority_queue.unfollow(&twitter, 1, 2)
	feed1 = heap_or_priority_queue.get_news_feed(&twitter, 1)
	testing.expect(t, slice.equal(feed1[:], {10}), "Expect feed1 to contain tweet with id 10")
	testing.expect_value(t, len(feed1), 1)
}

@(test)
test_find_median_from_data_stream :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	mf: heap_or_priority_queue.Median_Finder
	heap_or_priority_queue.init_median_finder(&mf)
	defer heap_or_priority_queue.destroy_median_finder(&mf)

	heap_or_priority_queue.add_num(&mf, 1)
	testing.expect_value(t, heap_or_priority_queue.find_median(&mf), 1.0)
	heap_or_priority_queue.add_num(&mf, 3)
	testing.expect_value(t, heap_or_priority_queue.find_median(&mf), 2.0)
	heap_or_priority_queue.add_num(&mf, 2)
	testing.expect_value(t, heap_or_priority_queue.find_median(&mf), 2.0)
}
