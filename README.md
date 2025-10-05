# jaseci
Calculator Walker Project

This project demonstrates a walker-based calculator system using the byllm framework and a language model integration. It supports basic arithmetic operations (+, -, *, /) through a Calculator walker and generates contextual messages using a language model.

Features

Calculator Walker

Handles arithmetic operations using operands and an operator.

Can be extended to support additional operations.

Language Model Integration

Uses byllm.llm.Model to generate messages for calculations dynamically.

Example function: give_message(expression: str, result: float) -> str

Node System

calc node stores the result of calculations for further processing.

Entry Points

__main__ entry spawns multiple calculator instances with predefined operations.

Usage

Import Required Modules

import random
from byllm.llm import Model


Initialize Language Model

llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False)


Define Helper Function

def give_message(expression: str, result: float) -> str by llm():
    # Generates a dynamic message for the calculation


Define Calculator Walker

walker Calculator:
    has operand1: float
    has operand2: float
    has operator: str

    can start with `root entry`
    can process_calculation with calc entry


Define Result Node

node calc:
    has result: float


Spawn Calculators

with entry:__main__:
    root spawn Calculator(operand1=5, operand2=3, operator="+")
    root spawn Calculator(operand1=10, operand2=2, operator="-")
    root spawn Calculator(operand1=4, operand2=6, operator="*")
    root spawn Calculator(operand1=12, operand2=4, operator="/")

Example

The __main__ entry will create four calculator instances:

Operand 1	Operand 2	Operator	Result
5	3	+	8
10	2	-	8
4	6	*	24
12	4	/	3

The give_message function can then generate custom messages for each calculation.

Requirements

Python 3.8+

byllm framework

Gemini LLM model: "gemini/gemini-2.0-flash"

Notes

The walker pattern allows modeling stateful behaviors.

Nodes are used to store calculation results and can be extended for more complex workflows.