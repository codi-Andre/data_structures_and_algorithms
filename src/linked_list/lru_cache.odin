package linked_list

// Time complexity: O(1) | Space complexity: O(n)

LRU_Cache :: struct {
	capacity: int,
	cache:    map[int]^List_Node,
	left:     ^List_Node,
	right:    ^List_Node,
}

lru_cache_init :: proc(
	lru: ^LRU_Cache,
	capacity: int,
	allocator := context.allocator,
	loc := #caller_location,
) {
	lru.capacity = capacity
	lru.cache = make(map[int]^List_Node, allocator, loc)
	lru.left = new(List_Node, allocator, loc)
	lru.right = new(List_Node, allocator, loc)
	lru.left.next = lru.right
	lru.right.prev = lru.left
}

lru_cache_remove :: proc(node: ^List_Node) {
	prev, next := node.prev, node.next
	prev.next = next
	next.prev = prev
}

lru_cache_insert :: proc(lru: ^LRU_Cache, node: ^List_Node) {
	prev := lru.right.prev
	prev.next = node
	node.prev = prev
	node.next = lru.right
	lru.right.prev = node
}

lru_cache_get :: proc(lru: ^LRU_Cache, key: int) -> int {
	if key in lru.cache {
		node := lru.cache[key]
		lru_cache_remove(node)
		lru_cache_insert(lru, node)
		return node.val
	}
	return -1
}

lru_cache_put :: proc(
	lru: ^LRU_Cache,
	key, value: int,
	allocator := context.allocator,
	loc := #caller_location,
) {
	if key in lru.cache {
		lru_cache_remove(lru.cache[key])
	}
	new_node := new(List_Node, allocator, loc)
	new_node.key = key
	new_node.val = value
	lru.cache[key] = new_node
	lru_cache_insert(lru, new_node)

	if len(lru.cache) > lru.capacity {
		node := lru.left.next
		lru_cache_remove(node)
		delete_key(&lru.cache, node.key)
	}
}
