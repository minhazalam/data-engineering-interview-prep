from dsa.linked_list.linked_list_basics import Node


def has_cycle(head: Node | None) -> bool:
    """
    :type head: ListNode
    :rtype: bool
    """
    fast = slow = head
    while fast and fast.next:
        slow = slow.next
        fast = fast.next.next
        if fast is slow:
            return True
    return False
