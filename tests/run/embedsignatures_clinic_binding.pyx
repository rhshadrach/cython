# cython: embedsignature=True
# cython: embedsignature.format=clinic
# cython: binding=True

include "skip_limited_api_helper.pxi"

cpdef f00(a, b=42):
    return a

ctypedef fused number:
    int
    double

cpdef number f01(number x, bint flag=True):
    return x

__doc__ = ur"""
>>> f00.__doc__ is None
True
>>> f01.__doc__ is None
True
"""


cdef class Foo:
    "Foo docstring"

    def __init__(self, a, b=42):
        "init Foo"
        pass


cdef class Bar:
    def __init__(self, a, b=42):
        pass

    def __getitem__(self, key):
        pass


__doc__ += ur"""
>>> print(Foo.__doc__)
Foo docstring
>>> print(Foo.__text_signature__)
(a, b=42)

>>> Bar.__doc__ is None
True
>>> print(Bar.__text_signature__)
(a, b=42)

>>> import inspect
>>> print(inspect.signature(Foo))
(a, b=42)
"""


@skip_if_limited_api("known bugs")
def test_nonlimited_api():
    """
    >>> print(Foo.__init__.__doc__)
    init Foo
    >>> print(Foo.__init__.__text_signature__)
    ($self, a, b=42)

    >>> Bar.__init__.__doc__ is None
    True
    >>> print(Bar.__init__.__text_signature__)
    ($self, a, b=42)
    >>> print(Bar.__getitem__.__text_signature__)
    ($self, key)

    >>> import inspect
    >>> print(inspect.signature(Bar.__init__))
    (self, /, a, b=42)
    """
