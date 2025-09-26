
import random;
import from byllm.llm { Model }

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);


def give_message(expression: str, result: float) -> str by llm();

walker Calculator {
    has operand1: float;
    has operand2: float;
    has operator: str;

    can start with `root entry;
    can process_calculation with calc entry;
}

node calc {
    has result: float;
}

with entry:__main__ {
    root spawn Calculator(operand1=5, operand2=3, operator="+");
    root spawn Calculator(operand1=10, operand2=2, operator="-");
    root spawn Calculator(operand1=4, operand2=6, operator="*");
    root spawn Calculator(operand1=12, operand2=4, operator="/");
}
