from dsa.linked_list.linked_list_basics import Node


def reverse_linked_list(head: Node | None) -> Node | None:
    prev_node, curr_node = None, head
    while curr_node:
        next_node = curr_node.next
        curr_node.next = prev_node

        prev_node = curr_node
        curr_node = next_node
    return prev_node


def reverse_linked_list_recursive(
    head: Node | None,
) -> Node | None:
    if head is None or head.next is None:
        return head
    new_head = reverse_linked_list_recursive(head.next)

    head.next.next = head
    head.next = None
    return new_head
