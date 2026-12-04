# Linked List

## Reverse Linked List (easy)

Given the beginning of a singly linked list `head`, reverse the list, and return the new beginning of the list.

Example 1:

```
Input: head = [0,1,2,3]

Output: [3,2,1,0]
```

Example 2:

```
Input: head = []

Output: []
```

Constraints:

`0 <= The length of the list <= 1000.`
`-1000 <= Node.val <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(1)` space, where `n` is the length of the given list.



## Merge Two Sorted Linked Lists (easy)

You are given the heads of two sorted linked lists `list1` and `list2`.

Merge the two lists into one sorted linked list and return the head of the new sorted linked list.

The new list should be made up of nodes from `list1` and `list2`.

Example 1:

```
Input: list1 = [1,2,4], list2 = [1,3,5]

Output: [1,1,2,3,4,5]
```

Example 2:

```
Input: list1 = [], list2 = [1,2]

Output: [1,2]
```

Example 3:

```
Input: list1 = [], list2 = []

Output: []
```

Constraints:

- `0 <= The length of the each list <= 100`.
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n + m)` time and `O(1)` space, where `n` is the length of `list1` and `m` is the length of `list2`.



## Linked List Cycle Detection (easy)

Given the beginning of a linked list `head`, return `true` if there is a cycle in the linked list. Otherwise, return `false`.

There is a cycle in a linked list if at least one node in the list can be visited again by following the `next` pointer.

Internally, `index` determines the index of the beginning of the cycle, if it exists. The tail node of the list will set it's `next` pointer to the `index-th` node. If `index = -1`, then the tail node points to `null` and no cycle exists.

> Note: `index` is not given to you as a parameter.

Example 1:


```
Input: head = [1,2,3,4], index = 1

Output: true
```

Explanation: There is a cycle in the linked list, where the tail connects to the 1st node (0-indexed).

Example 2:


```
Input: head = [1,2], index = -1

Output: false
```

Constraints:

- `0 <= Length of the list <= 1000.`
- `-1000 <= Node.val <= 1000`
- `index` is `-1` or a valid index in the linked list.

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(1)` space, where `n` is the length of the given list.



## Reorder Linked List (medium)

You are given the head of a singly linked-list.

The positions of a linked list of `length = 7` for example, can intially be represented as:

`[0, 1, 2, 3, 4, 5, 6]`

Reorder the nodes of the linked list to be in the following order:

`[0, 6, 1, 5, 2, 4, 3]`

In the general case, label the nodes by their original zero-based positions from 0 to n - 1. After reordering, those original positions appear in this order:

`[0, n-1, 1, n-2, 2, n-3, ...]`

These numbers represent node positions, not the values stored in the nodes.

You may not modify the values in the list's nodes, but instead you must reorder the nodes themselves.


Example 1:

```
Input: head = [2,4,6,8]

Output: [2,8,4,6]
```

Example 2:

```
Input: head = [2,4,6,8,10]

Output: [2,10,4,8,6]
```

Constraints:

- `1 <= Length of the list <= 1000`.
- `1 <= Node.val <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(1)` space, where `n` is the length of the given list.



## Remove Nth Node From End of List (medium)

Given the head of a linked list and an integer `n`, remove the `nth` node from the end of the list and return its head.

Example 1:

```
Input: head = [1,2,3,4], n = 2

Output: [1,2,4]
```

Example 2:

```
Input: head = [5], n = 1

Output: []
```

Example 3:

```
Input: head = [1,2], n = 2

Output: [2]
```

Constraints:

- The number of nodes in the list is `sz`.
- `1 <= sz <= 30`
- `0 <= Node.val <= 100`
- `1 <= n <= sz`

Recommended Time & Space Complexity:

You should aim for a solution with `O(N)` time and `O(1)` space, where `N` is the length of the given list.



## Add Two Numbers (medium)

You are given two non-empty linked lists, `l1` and `l2`, where each represents a non-negative integer.

The digits are stored in reverse order, e.g. the number 321 is represented as `1 -> 2 -> 3 ->` in the linked list.

Each of the nodes contains a single digit. You may assume the two numbers do not contain any leading zero, except the number `0` itself.

Return the sum of the two numbers as a linked list.

Example 1:

```
1 -> 2 -> 3  
4 -> 5 -> 6
___________
5 -> 7 -> 9

Input: l1 = [1,2,3], l2 = [4,5,6]

Output: [5,7,9]

Explanation: 321 + 654 = 975.
```

Example 2:

```
Input: l1 = [9], l2 = [9]

Output: [8,1]
```

Constraints:

- `1 <= l1.length, l2.length <= 100`.
- `0 <= Node.val <= 9`

Recommended Time & Space Complexity:

You should aim for a solution with `O(m + n)` time and `O(1)` space, where `m` is the length of list `l1` and `n` is the length of list `l2`.



## Find the Duplicate Number (medium)

You are given an array of integers `nums` containing `n + 1` integers. Each integer in `nums` is in the range `[1, n]` inclusive.

There is exactly one repeated integer in `nums`, and every other integer appears at most once.

Return the repeated integer.

Example 1:

```
Input: nums = [1,2,3,2,2]

Output: 2
```

Example 2:

```
Input: nums = [1,2,3,4,4]

Output: 4
```

Follow-up: Can you solve the problem without modifying the array `nums` and using O(1) extra space?

Constraints:

- `1 <= n <= 10,000`
- `nums.length == n + 1`
- `1 <= nums[i] <= n`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(1)` space without modifying the input array, where `n` is the size of the input array.



## Copy Linked List with Random Pointer (medium)

You are given the head of a linked list of length `n`. Unlike a singly linked list, each node contains an additional pointer `random`, which may point to any node in the list, or `null`.

Create a deep copy of the list.

The deep copy should consist of exactly `n` new nodes, each including:

- The original value `val` of the copied node
- A `next` pointer to the new node corresponding to the `next` pointer of the original node
- A `random` pointer to the new node corresponding to the `random` pointer of the original node

> Note: None of the pointers in the new list should point to nodes in the original list.

Return the head of the copied linked list.

In the examples, the linked list is represented as a list of `n` nodes. Each node is represented as a pair of `[val, random_index]` where `random_index` is the index of the node (0-indexed) that the `random` pointer points to, or `null` if it does not point to any node.

Example 1:

```
Input: head = [[3,null],[7,3],[4,0],[5,1]]

Output: [[3,null],[7,3],[4,0],[5,1]]
```

Example 2:

```
Input: head = [[1,null],[2,2],[3,2]]

Output: [[1,null],[2,2],[3,2]]
```

Constraints:

- `0 <= n <= 100`
- `-100 <= Node.val <= 100`
- Node values are not guaranteed to be unique.
- `random` is `null` or is pointing to some node in the linked list.

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(n)` time and `O(n)` space, where `n` is the length of the given list.



## LRU Cache (medium)

Implement the Least Recently Used (LRU) cache class `LRUCache`. The class should support the following operations

- `LRUCache(int capacity)` Initialize the LRU cache of size `capacity`.
- `int get(int key)` Return the value corresponding to the `key` if the `key` exists, otherwise return `-1`.
- `void put(int key, int value)` Update the `value` of the `key` if the `key` exists. Otherwise, add the `key-value` pair to the cache. If the introduction of the new pair causes the cache to exceed its capacity, remove the least recently used key.
A key is considered used if a get or a put operation is called on it.

Ensure that `get` and `put` each run in O(1) average time complexity.

Example 1:

```
Input:
["LRUCache", [2], "put", [1, 10],  "get", [1], "put", [2, 20], "put", [3, 30], "get", [2], "get", [1]]

Output:
[null, null, 10, null, null, 20, -1]

Explanation:
LRUCache lRUCache = new LRUCache(2);
lRUCache.put(1, 10);  // cache: {1=10}
lRUCache.get(1);      // return 10
lRUCache.put(2, 20);  // cache: {1=10, 2=20}
lRUCache.put(3, 30);  // cache: {2=20, 3=30}, key=1 was evicted
lRUCache.get(2);      // returns 20 
lRUCache.get(1);      // return -1 (not found)
```

Constraints:

- `1 <= capacity <= 3000`
- `0 <= key <= 10^4`
- `0 <= value <= 10^5`
- At most `2 * 10^5` calls will be made to `get` and `put`.

Recommended Time & Space Complexity:

You should aim for a solution with `O(1)` time for each `put()` and `get()` function call and an overall space of `O(n)`, where `n` is the capacity of the `LRU` cache.



## Merge K Sorted Linked Lists (hard)

You are given an array of `k` linked lists `lists`, where each list is sorted in ascending order.

Return the sorted linked list that is the result of merging all of the individual linked lists.

Example 1:

```
Input: lists = [[1,2,4],[1,3,5],[3,6]]

Output: [1,1,2,3,3,4,5,6]
```

Example 2:

```
Input: lists = []

Output: []
```

Example 3:

```
Input: lists = [[]]

Output: []
```

Constraints:

- `0 <= lists.length <= 10000`
- `0 <= lists[i].length <= 500`
- `-10000 <= lists[i][j] <= 10000`
- `lists[i]` is sorted in ascending order.
- The sum of `lists[i].length` will not exceed 10000.

Recommended Time & Space Complexity:

You should aim for a solution with `O(k + n log k)` time and `O(k)` auxiliary space, where `k` is the total number of lists and `n` is the total number of nodes across all lists. The `O(k)` term accounts for visiting all input list heads, including empty lists. The hints below use iterative divide and conquer with arrays of merged list heads.



## Reverse Nodes in K-Group (hard)

You are given the head of a singly linked list `head` and a positive integer `k`.

You must reverse the first `k` nodes in the linked list, and then reverse the next `k` nodes, and so on. If there are fewer than `k` nodes left, leave the nodes as they are.

Return the modified list after reversing the nodes in each group of `k`.

You are only allowed to modify the nodes' `next` pointers, not the values of the nodes.

Example 1:

```
1 -> 2 -> 3 -> 4 -> 5 -> 6

3 -> 2 -> 1 -> 6 -> 5 -> 4

Input: head = [1,2,3,4,5,6], k = 3

Output: [3,2,1,6,5,4]
```

Example 2:

```
1 -> 2 -> 3 -> 4 -> 5

3 -> 2 -> 1 -> 4 -> 5

Input: head = [1,2,3,4,5], k = 3

Output: [3,2,1,4,5]
```

Constraints:

- The length of the linked list is `n`.
- `1 <= k <= n <= 5000`
- `0 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(1)` space, where `n` is the length of the given list.
