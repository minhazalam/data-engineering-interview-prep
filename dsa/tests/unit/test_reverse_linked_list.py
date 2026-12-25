from dsa.linked_list.reverse_linked_list import (
    reverse_linked_list,
    reverse_linked_list_recursive,
)
from dsa.tests.unit.test_linked_list_basics import (
    build_linked_list,
    linked_list_to_list,
)


def test_reverse_linked_list():
    head = build_linked_list([10, 20, 30, 40])

    new_head = reverse_linked_list(head)

    assert linked_list_to_list(new_head) == [40, 30, 20, 10]


def test_reverse_empty_linked_list():
    assert reverse_linked_list(None) is None


def test_reverse_single_node_linked_list():
    head = build_linked_list([10])

    new_head = reverse_linked_list(head)

    assert linked_list_to_list(new_head) == [10]


def test_reverse_linked_list_reuses_original_nodes():
    head = build_linked_list([10, 20, 30])

    original_nodes = []
    current = head
    while current:
        original_nodes.append(current)
        current = current.next

    new_head = reverse_linked_list(head)

    reversed_nodes = []
    current = new_head
    while current:
        reversed_nodes.append(current)
        current = current.next

    assert reversed_nodes == original_nodes[::-1]


# Recursive
def test_reverse_linked_list_recursive():
    head = build_linked_list([10, 20, 30, 40])

    new_head = reverse_linked_list_recursive(head)

    assert linked_list_to_list(new_head) == [40, 30, 20, 10]


def test_reverse_empty_linked_list_recursive():
    assert reverse_linked_list_recursive(None) is None


def test_reverse_single_node_linked_list_recursive():
    head = build_linked_list([10])

    new_head = reverse_linked_list_recursive(head)

    assert linked_list_to_list(new_head) == [10]


def test_reverse_linked_list_reuses_original_nodes_recursive():
    head = build_linked_list([10, 20, 30])

    original_nodes = []
    current = head
    while current:
        original_nodes.append(current)
        current = current.next

    new_head = reverse_linked_list_recursive(head)

    reversed_nodes = []
    current = new_head
    while current:
        reversed_nodes.append(current)
        current = current.next

    assert reversed_nodes == original_nodes[::-1]
