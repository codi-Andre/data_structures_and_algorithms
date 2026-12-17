# Trees

## Invert Binary Tree (easy)

You are given the root of a binary tree `root`. Invert the binary tree and return its root.

Example 1:

```
     1              1
    / \            / \
   /   \          /   \ 
  2     3   ->   3     2
 / \   / \      / \   / \
4   5 6   7    7   6 5   4

Input: root = [1,2,3,4,5,6,7]

Output: [1,3,2,7,6,5,4]
```

Example 2:

```
     3        3
    / \  ->  / \
   2   1    1   2

Input: root = [3,2,1]

Output: [3,1,2]
```

Example 3:

```
Input: root = []

Output: []
```

Constraints:

- `0 <= The number of nodes in the tree <= 100`.
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with O(n) time and O(n) space, where n is the number of nodes in the tree.



## Maximum Depth of Binary Tree (easy)

Given the `root` of a binary tree, return its depth.

The depth of a binary tree is defined as the number of nodes along the longest path from the root node down to the farthest leaf node.

Example 1:

```
     1
    / \
   2   3
      / 
     4   

Input: root = [1,2,3,null,null,4]

Output: 3
```

Example 2:

```
Input: root = []

Output: 0
```

Constraints:

- `0 <= The number of nodes in the tree <= 100`.
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the tree.



## Diameter of Binary Tree (easy)

The diameter of a binary tree is defined as the length of the longest path between any two nodes within the tree. The path does not necessarily have to pass through the root.

The length of a path between two nodes in a binary tree is the number of edges between the nodes. Note that the path can not include the same node twice.

Given the root of a binary tree `root`, return the diameter of the tree.

Example 1:

```
     1
      \
       2
      / \
     3   4
    /
   5

Input: root = [1,null,2,3,4,5]

Output: 3
```

Explanation: 3 is the length of the path [1,2,3,5] or [5,3,2,4].

Example 2:

```
Input: root = [1,2,3]

Output: 2
```

Constraints:

- `1 <= number of nodes in the tree <= 100`
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the tree.



## Same Binary Tree (easy)

Given the roots of two binary trees `p` and `q`, return `true` if the trees are equivalent, otherwise return `false`.

Two binary trees are considered equivalent if they share the exact same structure and the nodes have the same values.

Example 1:

```
  1      1     
 / \    / \
2   3  2   3

Input: p = [1,2,3], q = [1,2,3]

Output: true
```

Example 2:

```
  4      4     
 /        \
7          7

Input: p = [4,7], q = [4,null,7]

Output: false
```

Example 3:

```
  1      1     
 / \    / \
2   3  3   2

Input: p = [1,2,3], q = [1,3,2]

Output: false
```

Constraints:

- `0 <= The number of nodes in both trees <= 100`.
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the tree.



## Balanced Binary Tree (easy)

Given a binary tree, return `true` if it is height-balanced and `false` otherwise.

A height-balanced binary tree is defined as a binary tree in which the left and right subtrees of every node differ in height by no more than 1.

Example 1:

```
     1
    / \
   2   3
      / 
     4   

Input: root = [1,2,3,null,null,4]

Output: true
```

Example 2:

```
     1
    / \
   2   3
      / 
     4  
    /
   5

Input: root = [1,2,3,null,null,4,null,5]

Output: false
```

Example 3:

```
Input: root = []

Output: true
```

Constraints:

- The number of nodes in the tree is in the range `[0, 1000]`.
- `-1000 <= Node.val <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the tree.



## Subtree of Another Tree (easy)

Given the roots of two binary trees `root` and `subRoot`, return `true` if there is a subtree of `root` with the same structure and node values of `subRoot` and `false` otherwise.

A subtree of a binary tree `tree` is a tree that consists of a node in `tree` and all of this node's descendants. The tree `tree` could also be considered as a subtree of itself.


Example 1:

```
   root  
     1             
    / \        subroot     
   2   3   ->     2  
  / \            / \  
 4   5          5   4  

Input: root = [1,2,3,4,5], subRoot = [2,4,5]

Output: true
```

Example 2:

```
    root  
      1             
     / \        subroot     
    2   3   ->     2  
   / \            / \  
  4   5          5   4  
 /
6
Input: root = [1,2,3,4,5,null,null,6], subRoot = [2,4,5]

Output: false
```

Constraints:

- The number of nodes in the `root` tree is in the range `[1, 2000]`.
- The number of nodes in the `subRoot` tree is in the range `[1, 1000]`.
- `-10^4 <= root.val <= 10^4`
- `-10^4 <= subRoot.val <= 10^4`

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(m * n)` time and `O(m + n)` space, where `n` and `m` are the number of nodes in `root` and `subRoot`, respectively.


## Lowest Common Ancestor in Binary Search Tree (medium)

Given a binary search tree (BST) where all node values are unique, and two nodes from the tree `p` and `q`, return the lowest common ancestor (LCA) of the two nodes.

The lowest common ancestor between two nodes `p` and `q` is the lowest node in a tree `T` such that both `p` and `q` are descendants. The ancestor is allowed to be a descendant of itself.


Example 1:

```


Input: root = [5,3,8,1,4,7,9,null,2], p = 3, q = 8

Output: 5
```

Example 2:

```


Input: root = [5,3,8,1,4,7,9,null,2], p = 3, q = 4

Output: 3
```

Explanation: The LCA of nodes 3 and 4 is 3, since a node can be a descendant of itself.

Constraints:

- `2 <= The number of nodes in the tree <= 100`.
- `-100 <= Node.val <= 100`
- `p != q`
- `p` and `q` will both exist in the BST.

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(h)` time and `O(h)` space, where `h` is the height of the given tree.



## Binary Tree Level Order Traversal (medium)

Given a binary tree `root`, return the level order traversal of it as a nested list, where each sublist contains the values of nodes at a particular level in the tree, from left to right.

Example 1:

```
     1     
    / \    
   /   \   
  2     3  
 / \   / \ 
4   5 6   7

Input: root = [1,2,3,4,5,6,7]

Output: [[1],[2,3],[4,5,6,7]]
```

Example 2:

```
Input: root = [1]

Output: [[1]]
```

Example 3:

```
Input: root = []

Output: []
```

Constraints:

- `0 <= The number of nodes in the tree <= 2000`.
- `-1000 <= Node.val <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.



## Binary Tree Right Side View (medium)

You are given the `root` of a binary tree. Return only the values of the nodes that are visible from the right side of the tree, ordered from top to bottom.

Example 1:

```
     1     <-
    / \  
   2   3   <-
    \   \ 
     4   5 <-

Input: root = [1,2,3,null,4,null,5]

Output: [1,3,5]
```

Example 2:

```
      1   <-
     / \  
    2   3 <-
   /     
  4       <-
 /
5         <-

Input: root = [1,2,3,4,null,null,null,5]

Output: [1,3,4,5]
```

Example 3:

```
Input: root = [1,null,2]

Output: [1,2]
```

Example 4:

```
Input: root = []

Output: []
```

Constraints:

- `0 <= number of nodes in the tree <= 100`
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.



## Count Good Nodes in Binary Tree (medium)

Within a binary tree, a node `x` is considered good if the path from the root of the tree to the node `x` contains no nodes with a value greater than the value of node `x`.

Given the root of a binary tree `root`, return the number of **good** nodes within the tree.

Example 1:

```
     2    
    / \  
   1   1  
  /   / \ 
 3   1   5

Input: root = [2,1,1,3,null,1,5]

Output: 3
```

Example 2:

```
     1    
    / \  
   2  -1  
  / \    
 3   4  

Input: root = [1,2,-1,3,4]

Output: 4
```

Constraints:

- `1 <= number of nodes in the tree <= 100,000`
- `-100 <= Node.val <= 100`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.



## Valid Binary Search Tree (medium)

Given the `root` of a binary tree, return `true` if it is a valid binary search tree, otherwise return `false`.

A valid binary search tree satisfies the following constraints:

- The left subtree of every node contains only nodes with keys less than the node's key.
- The right subtree of every node contains only nodes with keys greater than the node's key.
- Both the left and right subtrees are also binary search trees.

Example 1:

```
     2  
    / \ 
   1   3

Input: root = [2,1,3]

Output: true
```

Example 2:

```
     1  
    / \ 
   2   3

Input: root = [1,2,3]

Output: false
```

Explanation: The root node's value is 1 but its left child's value is 2 which is greater than 1.

Constraints:

- `1 <= The number of nodes in the tree <= 10000`.
- `-1000000000 <= Node.val <= 1000000000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.



## Kth Smallest Integer in BST (medium)

Given the `root` of a binary search tree, and an integer `k`, return the `kth` smallest value (1-indexed) in the tree.

A binary search tree satisfies the following constraints:

- The left subtree of every node contains only nodes with keys less than the node's key.
- The right subtree of every node contains only nodes with keys greater than the node's key.
- Both the left and right subtrees are also binary search trees.

Example 1:

```
     2  
    / \ 
   1   3

Input: root = [2,1,3], k = 1

Output: 1
```

Example 2:

```
     4  
    / \ 
   3   5
  /
 2

Input: root = [4,3,5,2,null], k = 4

Output: 5
```

Constraints:

- `1 <= k <= The number of nodes in the tree <= 10,000`.
- `0 <= Node.val <= 10,000`

Recommended Time & Space Complexity:

You should aim for a solution as good or better than `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.



## Construct Binary Tree from Preorder and Inorder Traversal (medium)

You are given two integer arrays `preorder` and `inorder`.

- `preorder` is the preorder traversal of a binary tree
- `inorder` is the inorder traversal of the same tree
- Both arrays are of the same size and consist of unique values.

Rebuild the binary tree from the preorder and inorder traversals and return its root.

Example 1:

```
     1
    / \
   2   3
        \
         4
      
Input: preorder = [1,2,3,4], inorder = [2,1,3,4]

Output: [1,2,3,null,null,null,4]
```

Example 2:

```
Input: preorder = [1], inorder = [1]

Output: [1]
```

Constraints:

- `1 <= inorder.length <= 2001`.
- `inorder.length == preorder.length`
- `-1000 <= preorder[i], inorder[i] <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes.



## Binary Tree Maximum Path Sum (hard)

Given the `root` of a non-empty binary tree, return the maximum path sum of any non-empty path.

A path in a binary tree is a sequence of nodes where each pair of adjacent nodes has an edge connecting them. A node can not appear in the sequence more than once. The path does not necessarily need to include the root.

The path sum of a path is the sum of the node's values in the path.

Example 1:

```
     1  
    / \ 
   2   3
   
Input: root = [1,2,3]

Output: 6
```

Explanation: The path is 2 -> 1 -> 3 with a sum of 2 + 1 + 3 = 6.

Example 2:

```
    -15    
    / \  
  10   20  
       / \ 
     15   5
    /
  -5

Input: root = [-15,10,20,null,null,15,5,-5]

Output: 40
```

Explanation: The path is 15 -> 20 -> 5 with a sum of 15 + 20 + 5 = 40.

Constraints:

- `1 <= The number of nodes in the tree <= 30000`.
- `-1000 <= Node.val <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.



## Serialize and Deserialize Binary Tree (hard)

Implement an algorithm to serialize and deserialize a binary tree.

Serialization is the process of converting an in-memory structure into a sequence of bits so that it can be stored or sent across a network to be reconstructed later in another computer environment.

You just need to ensure that a binary tree can be serialized to a string and this string can be deserialized to the original tree structure. There is no additional restriction on how your serialization/deserialization algorithm should work.

> Note: The input/output format in the examples is the same as how NeetCode serializes a binary tree. You do not necessarily need to follow this format.

Example 1:

```
     1    
    / \  
   2   3  
      / \ 
     4   5

Input: root = [1,2,3,null,null,4,5]

Output: [1,2,3,null,null,4,5]
```

Example 2:

```
Input: root = []

Output: []
```

Constraints:

- `0 <= The number of nodes in the tree <= 10,000`.
- `-1000 <= Node.val <= 1000`

Recommended Time & Space Complexity:

You should aim for a solution with `O(n)` time and `O(n)` space, where `n` is the number of nodes in the given tree.
