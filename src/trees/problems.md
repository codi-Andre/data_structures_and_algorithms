# Trees

## Maximum Depth of Binary Tree (easy)

Given the `root` of a binary tree, return its depth.

The depth of a binary tree is defined as the number of nodes along the longest path from the root node down to the farthest leaf node.

Example 1:

```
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
