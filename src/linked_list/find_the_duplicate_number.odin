package linked_list

// Time complexity: O(n) | Space complexity: O(1)

find_the_duplicate_number :: proc(nums: []int) -> (slow2: int) {
	slow, fast := 0, 0
	for true {
		slow = nums[slow]
		fast = nums[nums[fast]]
		if slow == fast do break
	}
	for true {
		slow = nums[slow]
		slow2 = nums[slow2]
		if slow == slow2 do return
	}
	return
}
