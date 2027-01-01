from dsa.linked_list.linked_list_basics import Node


def merge_two_sorted_lists(ptr1: Node | None, ptr2: Node | None) -> Node | None:
    res = tail = Node(0)
    while ptr1 and ptr2:
        if ptr1.data <= ptr2.data:
            tail.next = ptr1
            ptr1 = ptr1.next
            tail = tail.next
        else:
            tail.next = ptr2
            ptr2 = ptr2.next
            tail = tail.next
    tail.next = ptr1 or ptr2
    return res.next
