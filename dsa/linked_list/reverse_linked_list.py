from dsa.linked_list.linked_list_basics import Node


def reverse_linked_list(head: Node | None) -> Node | None:
    prev_node, curr_node = None, head
    while curr_node:
        next_node = curr_node.next
        curr_node.next = prev_node

        prev_node = curr_node
        curr_node = next_node
    return prev_node
