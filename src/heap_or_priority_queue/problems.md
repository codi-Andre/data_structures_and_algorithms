# Heap or Priority Queue

## Kth Largest Element in a Stream (easy)

Design a class to find the `kth` largest integer in a stream of values, including duplicates. E.g. the `2nd` largest from [1, 2, 3, 3] is `3`. The stream is not necessarily sorted.

Implement the following methods:

- `constructor(int k, int[] nums)` Initializes the object given an integer `k` and the stream of integers `nums`.
- `int add(int val)` Adds the integer `val` to the stream and returns the `kth` largest integer in the stream.

Example 1:

```
Input:
["KthLargest", [3, [1, 2, 3, 3]], "add", [3], "add", [5], "add", [6], "add", [7], "add", [8]]

Output:
[null, 3, 3, 3, 5, 6]

Explanation:
KthLargest kthLargest = new KthLargest(3, [1, 2, 3, 3]);
kthLargest.add(3);   // return 3
kthLargest.add(5);   // return 3
kthLargest.add(6);   // return 3
kthLargest.add(7);   // return 5
kthLargest.add(8);   // return 6
```

Constraints:

- `1 <= k <= 1000`
- `0 <= nums.length <= 1000`
- `-1000 <= nums[i] <= 1000`
- `-1000 <= val <= 1000`
- There will always be at least `k` integers in the stream when you search for the `kth` integer.

Recommended Time & Space Complexity:

You should aim for a solution with `O(nlog(k + 1))` initialization time, `O(log(k + 1))` time per `add()` call, and `O(k)` space. The total time is `O((n + m)log(k + 1))`, where `n` is the initial array length, `m` is the number of add() calls, and `k` is the rank of the largest number to track. These bounds assume the heap is trimmed during initialization as described in Hint 4.



## Last Stone Weight (easy)

You are given an array of integers `stones` where `stones[i]` represents the weight of the `ith` stone.

We want to run a simulation on the stones as follows:

- At each step we choose the two heaviest stones, with weights `x` and `y` (`x <= y`), and smash them together
- If `x == y`, both stones are destroyed
- If `x < y`, the stone of weight `x` is destroyed, and the stone of weight `y` has new weight `y - x`.

Continue the simulation until there is no more than one stone remaining.

Return the weight of the last remaining stone or return `0` if none remain.

Example 1:

```
Input: stones = [2,3,6,2,4]

Output: 1
```

Explanation:
We smash 6 and 4 and are left with a 2, so the array becomes [2,3,2,2].
We smash 3 and 2 and are left with a 1, so the array becomes [1,2,2].
We smash 2 and 2, so the array becomes [1].

Example 2:

```
Input: stones = [1,2]

Output: 1
```

Constraints:

- `1 <= stones.length <= 20`
- `1 <= stones[i] <= 100`

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(n log n)` time and `O(n)` space, where `n` is the size of the input array.



## K Closest Points to Origin (medium)

You are given an 2-D array `points` where `points[i] = [x_i, y_i]` represents the coordinates of a point on an X-Y axis plane. You are also given an integer `k`.

Return the `k` closest points to the origin `(0, 0)`.

The distance between two points is defined as the Euclidean distance (`sqrt((x1 - x2)^2 + (y1 - y2)^2)`).

You may return the answer in any order. The answer is **guaranteed** to be **unique**(except for the order in which the points are returned.)


Example 1:

```
           y
           │
         4 ┼
           │ 
         2 ┼ 
           │
x ── ┼ ── ─┼─ --- ┼ --- ┼ --- ---
    -2     │      2     4
        -2 ┼ 
           │

Input: points = [[0,2],[2,2]], k = 1

Output: [[0,2]]
```

Explanation : The distance between (0, 2) and the origin (0, 0) is 2. The distance between (2, 2) and the origin is sqrt(2^2 + 2^2) = 2.82842. So the closest point to the origin is (0, 2).


Example 2:

```
Input: points = [[0,2],[2,0],[2,2]], k = 2

Output: [[0,2],[2,0]]
```

Explanation: The output `[2,0],[0,2]` would also be accepted.


Constraints:

- `1 <= k <= points.length <= 1000`
- `-100 <= points[i][0], points[i][1] <= 100`

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(n log k)` time and `O(k)` space, where `n` is the size of the input array, and `k` is the number of points to be returned.



## Kth Largest Element in an Array (medium)

Given an unsorted array of integers `nums` and an integer `k`, return the `kth` largest element in the array.

By `kth` largest element, we mean the `kth` largest element in the sorted order, not the `kth` distinct element.

Follow-up: Can you solve it without sorting?

Example 1:

```
Input: nums = [2,3,1,5,4], k = 2

Output: 4
```

Example 2:

```
Input: nums = [2,3,1,1,5,5,4], k = 3

Output: 4
```

Constraints:

- `1 <= k <= nums.length <= 10000`
- `-1000 <= nums[i] <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(n log k)` time and `O(k)` space, where `n` is the size of the input array, and `k` represents the rank of the largest number to be returned (i.e., the `k-th` largest element).



## Task Scheduler (medium)

You are given an array of CPU tasks `tasks`, where `tasks[i]` is an uppercase english character from `A` to `Z`. You are also given an integer `n`.

Each CPU cycle allows the completion of a single task, and tasks may be completed in any order.

The only constraint is that identical tasks must be separated by at least `n` CPU cycles, to cooldown the CPU.

Return the minimum number of CPU cycles required to complete all tasks.

Example 1:

```
Input: tasks = ["X","X","Y","Y"], n = 2

Output: 5
```

Explanation: A possible sequence is: X -> Y -> idle -> X -> Y.

Example 2:

```
Input: tasks = ["A","A","A","B","C"], n = 3

Output: 9
```

Explanation: A possible sequence is: A -> B -> C -> Idle -> A -> Idle -> Idle -> Idle -> A.

Constraints:

- `1 <= tasks.length <= 10000`
- `0 <= n <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(m)` time and `O(1)` space, where `m` is the size of the input array.



## Design Twitter (medium)

Implement a simplified version of Twitter which allows users to post tweets, follow/unfollow each other, and view the `10` most recent tweets within their own news feed.

Users and tweets are uniquely identified by their IDs (integers).

Implement the following methods:

- `Twitter()` Initializes the twitter object.
- `void postTweet(int userId, int tweetId)` Publish a new tweet with ID `tweetId` by the user `userId`. You may assume that each `tweetId` is unique.
- `List<Integer> getNewsFeed(int userId)` Fetches at most the `10` most recent tweet IDs in the user's news feed. Each item must be posted by users who the user is following or by the user themself. Tweets IDs should be ordered from most recent to least recent.
- `void follow(int followerId, int followeeId)` The user with ID `followerId` follows the user with ID `followeeId`.
- `void unfollow(int followerId, int followeeId)` The user with ID `followerId` unfollows the user with ID `followeeId`.
- 
Example 1:

```
Input:
["Twitter", "postTweet", [1, 10], "postTweet", [2, 20], "getNewsFeed", [1], "getNewsFeed", [2], "follow", [1, 2], "getNewsFeed", [1], "getNewsFeed", [2], "unfollow", [1, 2], "getNewsFeed", [1]]

Output:
[null, null, null, [10], [20], null, [20, 10], [20], null, [10]]

Explanation:

Twitter twitter = new Twitter();
twitter.postTweet(1, 10); // User 1 posts a new tweet with id = 10.
twitter.postTweet(2, 20); // User 2 posts a new tweet with id = 20.
twitter.getNewsFeed(1);   // User 1's news feed should only contain their own tweets -> [10].
twitter.getNewsFeed(2);   // User 2's news feed should only contain their own tweets -> [20].
twitter.follow(1, 2);     // User 1 follows user 2.
twitter.getNewsFeed(1);   // User 1's news feed should contain both tweets from user 1 and user 2 -> [20, 10].
twitter.getNewsFeed(2);   // User 2's news feed should still only contain their own tweets -> [20].
twitter.unfollow(1, 2);   // User 1 unfollows user 2.
twitter.getNewsFeed(1);   // User 1's news feed should only contain their own tweets -> [10].
```

Constraints:

- `1 <= userId, followerId, followeeId <= 500`
- `0 <= tweetId <= 10^4`
- All the tweets have unique IDs.
- At most `3 * 10^4` calls will be made to `postTweet`, `getNewsFeed`, `follow`, and `unfollow`.
- A user cannot follow themself.

Recommended Time & Space Complexity:

You should aim for a solution with `O(n log n)` time for each `getNewsFeed()` function call, `O(1)` time for the remaining methods, and `O((N * m) + (N * M) + n)` space, where `n` is the number of `followeeIds` associated with the `userId`, `m` is the maximum number of tweets by any user, `N` is the total number of `userIds`, and `M` is the maximum number of followees for any user.



## Find Median From Data Stream (hard)

The median is the middle value in a sorted list of integers. For lists of even length, there is no middle value, so the median is the mean of the two middle values.

For example:

- For `arr = [1,2,3]`, the median is `2`.
For `arr = [1,2]`, the median is `(1 + 2) / 2 = 1.5`

Implement the MedianFinder class:

- `MedianFinder()` initializes the `MedianFinder` object.
- `void addNum(int num)` adds the integer `num` from the data stream to the data structure.
- `double findMedian()` returns the median of all elements so far.

Example 1:

```
Input:
["MedianFinder", "addNum", "1", "findMedian", "addNum", "3", "findMedian", "addNum", "2", "findMedian"]

Output:
[null, null, 1.0, null, 2.0, null, 2.0]

Explanation:
MedianFinder medianFinder = new MedianFinder();
medianFinder.addNum(1);    // arr = [1]
medianFinder.findMedian(); // return 1.0
medianFinder.addNum(3);    // arr = [1, 3]
medianFinder.findMedian(); // return 2.0
medianFinder.addNum(2);    // arr[1, 2, 3]
medianFinder.findMedian(); // return 2.0
```

Constraints:

- `-100,000 <= num <= 100,000`
- At most `50,000` calls will be made to `addNum` and `findMedian`.
- `findMedian` will only be called after adding at least one integer to the data structure.

Recommended Time & Space Complexity:

You should aim for a solution with `O(logn)` time for `addNum()`, `O(1)` time for `findMedian()`, and `O(n)` space, where `n` is the current number of elements.
