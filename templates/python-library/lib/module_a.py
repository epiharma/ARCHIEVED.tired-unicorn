# my_library/module_a.py

"""
Docstring describing the module's purpose.

This module provides classes and functions for ...
"""

class MyClass:
    """
    Docstring describing the class.

    Attributes:
        attr1 (int): Description of attr1.
        attr2 (str): Description of attr2.
    """

    def __init__(self, attr1, attr2="default_value"):
        """
        Initialize MyClass.

        Args:
            attr1 (int): Description of attr1.
            attr2 (str, optional): Description of attr2. Defaults to "default_value".
        """
        self.attr1 = attr1
        self.attr2 = attr2

    def my_method(self, arg1):
        """
        Docstring describing the method's purpose.

        Args:
            arg1 (type): Description of arg1.

        Returns:
            type: Description of the return value.

        Raises:
            ExceptionType: When something goes wrong.
        """
        # Method implementation
        return 0

def useful_function(arg1, arg2):
    """
    Docstring describing the function's purpose.

    Args:
        arg1 (type): Description of arg1.
        arg2 (type): Description of arg2.

    Returns:
        type: Description of the return value.
    """
    # Function implementation
    return 0

# Private helper function (convention: start with underscore)
def _private_helper(arg):
    """
    Helper functions internal to the module should have docstrings as well.
    """
    # ...
