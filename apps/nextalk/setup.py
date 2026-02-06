"""
NEXTALK - Comunicação/Chat
Setup file for Frappe app
"""

from setuptools import setup, find_packages

with open("README.md", "r", encoding="utf-8") as f:
    long_description = f.read()

setup(
    name="nextalk",
    version="1.0.0",
    description="NexTalk - Sistema de Comunicação Omnichannel",
    author="NexCore Team",
    author_email="dev@nexcore.com",
    packages=find_packages(),
    zip_safe=False,
    include_package_data=True,
    install_requires=[
        "frappe>=15.0.0",
    ],
    dependencies=[
        "nexcore",
    ],
)
