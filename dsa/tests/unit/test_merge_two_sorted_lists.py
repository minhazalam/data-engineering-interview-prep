from dsa.linked_list.merge_two_sorted_lists import merge_two_sorted_lists
from dsa.tests.unit.test_linked_list_basics import (
    build_linked_list,
    linked_list_to_list,
)


def test_merge_two_sorted_lists():
    list1 = build_linked_list([1, 3, 5])
    list2 = build_linked_list([2, 4, 6])

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == [1, 2, 3, 4, 5, 6]


def test_empty_first_list():
    list1 = None
    list2 = build_linked_list([2, 4, 6])

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == [2, 4, 6]


def test_empty_second_list():
    list1 = build_linked_list([2, 4, 6])
    list2 = None

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == [2, 4, 6]


def test_both_empty_lists():
    list1 = None
    list2 = None

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == []


def test_duplicate_values_in_two_sorted_lists():
    list1 = build_linked_list([1, 3, 3, 5])
    list2 = build_linked_list([2, 2, 4, 6])

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == [1, 2, 2, 3, 3, 4, 5, 6]


def test_unequal_length_two_sorted_lists():
    list1 = build_linked_list([1, 3, 3, 5])
    list2 = build_linked_list([2, 2, 4, 6, 8, 9, 10])

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == [1, 2, 2, 3, 3, 4, 5, 6, 8, 9, 10]


def test_negative_values_two_sorted_lists():
    list1 = build_linked_list([-1, 3, 3, 5])
    list2 = build_linked_list([-4, 2, 2, 6, 8, 9, 10])

    res = merge_two_sorted_lists(list1, list2)
    assert linked_list_to_list(res) == [-4, -1, 2, 2, 3, 3, 5, 6, 8, 9, 10]


def test_merge_reuses_original_nodes():
    list1 = build_linked_list([1, 3, 5])
    list2 = build_linked_list([2, 4, 6])

    # Capture original node references
    original_nodes = []

    current = list1
    while current:
        original_nodes.append(current)
        current = current.next

    current = list2
    while current:
        original_nodes.append(current)
        current = current.next

    # Merge the linked lists
    merged_head = merge_two_sorted_lists(list1, list2)

    # Capture merged node references
    merged_nodes = []
    current = merged_head

    while current:
        merged_nodes.append(current)
        current = current.next

    # Verify every merged node is an original node
    assert len(merged_nodes) == len(original_nodes)

    assert all(
        any(merged_node is original_node for original_node in original_nodes)
        for merged_node in merged_nodes
    )
