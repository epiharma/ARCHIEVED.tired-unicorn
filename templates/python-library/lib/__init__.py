# my_library/__init__.py

__version__ = "0.1.0"  # Define the library's version

# Import key modules, classes, or functions to make them available at the package level
from .module_a import MyClass
from .module_b import useful_function

# You can also use __all__ to explicitly define what gets imported with `from my_library import *`
__all__ = ["MyClass", "useful_function"]
