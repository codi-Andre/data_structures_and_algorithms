package heap_or_priority_queue

import pq "core:container/priority_queue"
import "core:container/queue"

// Time complexity: O(n) | Space complexity: O(N * m + N * M + n)

Twitter :: struct {
	count:      int,
	tweet_map:  map[int]queue.Queue([2]int),
	follow_map: map[int]map[int]struct{},
}

init_twitter :: proc(t: ^Twitter, allocator := context.allocator, loc := #caller_location) {
	t.count = 0
	t.tweet_map = make(map[int]queue.Queue([2]int), allocator, loc)
	t.follow_map = make(map[int]map[int]struct{}, allocator, loc)
}

destroy_twitter :: proc(t: ^Twitter) {
	t.count = 0

	for tweet in t.tweet_map {
		queue.destroy(&t.tweet_map[tweet])
	}
	delete(t.tweet_map)

	for follower in t.follow_map {
		delete(t.follow_map[follower])
	}
	delete(t.follow_map)
}

post_tweet :: proc(
	t: ^Twitter,
	user_id, tweet_id: int,
	allocator := context.allocator,
	loc := #caller_location,
) {
	if user_id not_in t.tweet_map {
		q: queue.Queue([2]int)
		queue.init(&q, 11, allocator, loc)
		t.tweet_map[user_id] = q
	}
	queue.enqueue(&t.tweet_map[user_id], [2]int{t.count, tweet_id})
	if queue.len(t.tweet_map[user_id]) > 10 {
		queue.dequeue(&t.tweet_map[user_id])
	}
	t.count -= 1
}

get_news_feed :: proc(
	t: ^Twitter,
	user_id: int,
	allocator := context.allocator,
	loc := #caller_location,
) -> [dynamic; 10]int {
	feed := [dynamic; 10]int{}

	if user_id not_in t.follow_map {
		t.follow_map[user_id] = make(map[int]struct{}, allocator, loc)
	}
	m := &t.follow_map[user_id]
	m[user_id] = {}

	min_heap: pq.Priority_Queue([4]int)
	pq.init(
		&min_heap,
		proc(a, b: [4]int) -> bool {return a[0] < b[0]},
		pq.default_swap_proc([4]int),
	)
	defer pq.destroy(&min_heap)

	if len(m) >= 10 {
		max_heap: pq.Priority_Queue([4]int)
		pq.init(
			&max_heap,
			proc(a, b: [4]int) -> bool {return a[0] < b[0]},
			pq.default_swap_proc([4]int),
		)
		defer pq.destroy(&max_heap)

		for follower_id in m {
			if follower_id not_in t.tweet_map do continue
			if queue.len(t.tweet_map[follower_id]) == 0 do continue

			q := t.tweet_map[follower_id]
			index := queue.len(q) - 1
			count, tweet_id := **queue.get(&q, index)

			pq.push(&max_heap, {-count, tweet_id, follower_id, index - 1})
			if pq.len(max_heap) > 10 do pq.pop(&max_heap)
		}

		for pq.len(max_heap) > 0 {
			negative_count, tweet_id, follower_id, next_index := **pq.pop(&max_heap)
			pq.push(&min_heap, {-negative_count, tweet_id, follower_id, next_index})
		}
	} else {
		for follower_id in m {
			if follower_id not_in t.tweet_map do continue
			if queue.len(t.tweet_map[follower_id]) == 0 do continue

			q := t.tweet_map[follower_id]
			index := queue.len(q) - 1
			count, tweet_id := **queue.get(&q, index)

			pq.push(&min_heap, {count, tweet_id, follower_id, index - 1})
		}
	}

	for pq.len(min_heap) > 0 && len(feed) < 10 {
		_, tweet_id, follower_id, next_index := **pq.pop(&min_heap)
		append(&feed, tweet_id)

		if next_index >= 0 {
			older_count, older_tweet_id := **queue.get(&t.tweet_map[follower_id], next_index)
			pq.push(&min_heap, {older_count, older_tweet_id, follower_id, next_index - 1})
		}
	}

	return feed
}

follow :: proc(
	t: ^Twitter,
	follower_id, followee_id: int,
	allocator := context.allocator,
	loc := #caller_location,
) {
	if follower_id not_in t.follow_map {
		t.follow_map[follower_id] = make(map[int]struct{}, allocator, loc)
	}
	m := &t.follow_map[follower_id]
	m[followee_id] = {}
}

unfollow :: proc(t: ^Twitter, follower_id, followee_id: int) {
	if follower_id in t.follow_map {
		delete_key(&t.follow_map[follower_id], followee_id)
	}
}
