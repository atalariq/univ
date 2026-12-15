from __future__ import annotations


class Node:
    def __init__(self, data):
        self.data = data
        self.next: Node | None = None


class Queue:
    def __init__(self):
        self.front: Node | None = None
        self.rear: Node | None = None
        self.size = 0

    def enqueue(self, data):
        node = Node(data)
        if self.rear is not None:
            self.rear.next = node
        self.rear = node
        if self.front is None:
            self.front = node
        self.size += 1

    def dequeue(self):
        if self.is_empty():
            raise IndexError("Queue is empty")
        assert self.front is not None
        data = self.front.data
        self.front = self.front.next
        if self.front is None:
            self.rear = None
        self.size -= 1
        return data

    def is_empty(self):
        return self.front is None
