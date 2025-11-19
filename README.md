# Task 1: Linked List Sorting in Assembly

## 🎯 Objective
Implement the function `struct node* sort(int n, struct node* node)` in x86 assembly. The goal is to transform an array of disconnected nodes into a singly linked list sorted in ascending order by manipulating their `next` pointers.

## ⚙️ Data Representation
The input data is provided as a contiguous array of `n` structures. The nodes are defined as follows:

```c
struct node {
    int val;
    struct node* next;
};
