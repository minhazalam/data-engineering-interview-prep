from dsa.linked_list.has_cycle import has_cycle
from dsa.tests.unit.test_linked_list_basics import (
    build_linked_list,
    linked_list_to_list,
)


def test_has_cycle():
    head = None
    res = has_cycle(head)
    assert res == False
