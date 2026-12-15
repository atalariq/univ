from __future__ import annotations


class Node:
    def __init__(self, data):
        self.data = data
        self.next: Node | None = None


class Stack:
    def __init__(self):
        self.top: Node | None = None
        self.size = 0

    def push(self, data):
        node = Node(data)
        node.next = self.top
        self.top = node
        self.size += 1

    def pop(self):
        if self.is_empty():
            raise IndexError("Stack is empty")
        assert self.top is not None
        data = self.top.data
        self.top = self.top.next
        self.size -= 1
        return data

    def peek(self):
        if self.is_empty():
            raise IndexError("Stack is empty")
        assert self.top is not None
        return self.top.data

    def is_empty(self):
        return self.top is None
