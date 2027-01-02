from dsa.linked_list.has_cycle import has_cycle


def test_has_cycle():
    head = None
    res = has_cycle(head)
    assert res == False
