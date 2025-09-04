# String Calculator

This is my implementation of the **String Calculator**

The goal of this exercise is not the calculator itself, but to demonstrate **Test-Driven Development (TDD)**:  
- Write a failing test first  
- Write the minimal code to pass 
- Refactor for clarity

The commit history in this repo shows each step of the TDD cycle.

---

## Requirements Implemented

1. Returns `0` for an empty string  
2. Returns the number itself for a single number input  
3. Returns the sum of numbers separated by commas  
4. Supports multiple numbers  
5. Supports newlines as delimiters in addition to commas  
6. Supports custom delimiters defined in the format `//<delimiter>\n<numbers>`  
   - Example: `//;\n1;2` → `3`  
7. Throws an exception for negative numbers  
   - Example: `1,-2,3,-4` → `Negative numbers not allowed: -2 -4`  

---

## Tech Stack

- **Language:** Ruby  
- **Testing:** RSpec  
- **Approach:** Test-Driven Development (TDD)

---

## Setup & Run

1. Clone the repository
   ```bash
   git clone git@github.com:subha71/string_calculator.git
   cd string_calculator
