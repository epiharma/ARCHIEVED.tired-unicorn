# docs/conf.py

import os
import sys
sys.path.insert(0, os.path.abspath('..'))  # Add your library to the path

project = 'my_library'
copyright = '2023, Your Name'
author = 'Your Name'
release = '0.1.0'  # The full version, including alpha/beta/rc tags

extensions = [
    'sphinx.ext.autodoc',  # Automatically generate documentation from docstrings
    'sphinx.ext.napoleon',  # Support for NumPy and Google style docstrings
]

templates_path = ['_templates']
exclude_patterns = ['_build', 'Thumbs.db', '.DS_Store']

html_theme = 'alabaster'  # Or choose another theme
html_static_path = ['_static']
