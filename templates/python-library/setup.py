from setuptools import setup, find_packages

setup(
    name='my-python-library',
    version='1.0.0',
    author='Your Name',
    author_email='your.email@example.com',
    description='A brief description of your library',
    long_description=open('README.md').read(),
    long_description_content_type='text/markdown',
    url='https://github.com/yourusername/my-python-library',
    packages=find_packages(),
    install_requires=[
        'numpy',  # Example dependencies
        'pandas'
    ],
    classifiers=[
        'Programming Language :: Python :: 3',
        'License :: OSI Approved :: MIT License',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)
