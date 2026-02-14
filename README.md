# Shell Scripting Quick Reference Guide

A comprehensive collection of Bash shell scripting examples for learning and revision.

## Table of Contents
1. [Basics](#basics)
2. [Variables](#variables)
3. [User Input](#user-input)
4. [Conditional Statements](#conditional-statements)
5. [Loops](#loops)
6. [Functions](#functions)
7. [Command-Line Arguments](#command-line-arguments)

---

## Basics

### Hello World (script.sh)
```bash
#!/bin/bash
echo "Hello World"
```
- `#!/bin/bash` - Shebang line, specifies the interpreter
- `echo` - Prints text to terminal

### Comments (comment_demo.sh)
```bash
# Single line comment

<<multi_line_comment
This is a multi-line comment
Everything between the markers is ignored
multi_line_comment
```

### Script Name (script_name.sh)
```bash
echo "the name of the script is ${0}"
```
- `$0` - Contains the script name

---

## Variables

### Variable Declaration (variable_script.sh)
```bash
name="saylee"
age=23
host=$(hostname)

echo "My name is $name and age is $age"
echo "host is $host"
```
- No spaces around `=` in assignment
- Access variables with `$variable` or `${variable}`
- `$(command)` - Command substitution

### Constants (constant_variable.sh)
```bash
readonly country="India"
echo "My favorite country is $country"
```
- `readonly` - Makes variable immutable
- Attempting to change will cause error

### Arithmetic Operations (cat_expr.sh)
```bash
a=5
echo "$a"        # Output: 5
let a=a+5
echo "$a"        # Output: 10
```
- `let` - Performs arithmetic operations
- Alternative: `a=$((a+5))`

---

## User Input

### Reading Input (input_script.sh)
```bash
# Method 1: Separate prompt and input
echo "what is your name"
read name

# Method 2: Inline prompt
read -p "what is your age: " age

echo "name is $name and age is $age"
```
- `read` - Reads user input into variable
- `read -p` - Displays prompt on same line

---

## Conditional Statements

### If-Else (conditional_statement.sh)
```bash
read -p "enter your age: " age

if [ $age -gt 18 ]
then 
    echo "you are eligible to vote"
else
    echo "you are not eligible to vote"
fi
```

### Multiple Conditions (multi-elif.sh)
```bash
read -p "enter country name: " country_name

if [ "$country_name" = "India" ]
then
    echo "You are from India"
elif [ "$country_name" = "Nepal" ]
then
    echo "You are from Nepal"
else
    echo "You are from earth"
fi
```

**Comparison Operators:**
- `-eq` - Equal to (numbers)
- `-ne` - Not equal to
- `-gt` - Greater than
- `-lt` - Less than
- `-ge` - Greater than or equal
- `-le` - Less than or equal
- `=` - String equality
- `!=` - String inequality

### Case Statement (switch.sh)
```bash
read choice

case $choice in
    a)date;;
    b)ls;;
    *)echo "invalid choice"
esac
```
- `case` - Multi-way branch statement
- `;;` - Breaks out of case
- `*)` - Default case
- `esac` - Ends case statement

---

## Loops

### For Loop (for_loop.sh)
```bash
# Range syntax
for i in {1..10}
do
    echo "$i"
done

# List syntax
for i in 1 2 3 4 5
do
    echo "$i"
done

# Iterate over file contents
items="/path/to/file.txt"
for i in $(cat $items)
do
    echo "$i"
done
```

### While Loop (while_loop.sh)
```bash
count=1
num=10
while [ $count -le $num ]
do
    echo "$count"
    count=$((count+1))
done
```
- Executes while condition is true
- `$((expression))` - Arithmetic expansion

### Until Loop (until-loop.sh)
```bash
count=21
num=10
until [ $count -le $num ]
do
    echo "$count"
    count=$((count-1))
done
```
- Executes until condition becomes true
- Opposite of while loop

### Break Statement (break.sh)
```bash
for i in {1..10}
do
    if (($i==5))
    then
        break
    fi
    echo "$i"
done
```
- `break` - Exits the loop immediately
- Prints 1-4, stops at 5

### Continue Statement (continue.sh)
```bash
for i in 1 2 3 4 5
do
    if [ $i -eq 3 ]
    then
        continue
    fi
    echo "$i"
done
```
- `continue` - Skips current iteration
- Prints 1,2,4,5 (skips 3)

---

## Functions

### Function Definition (functions.sh)
```bash
# Syntax 1
function fun1 {
    echo "my function 1"
    local num1=$1
    local num2=$2
    let sum=$num1+$num2
    echo "sum of $num1 and $num2 is $sum"
}

# Syntax 2
fun2() {
    echo "my function 2"
    local num1=$1
    local num2=$2
    let sum=$num1+$num2
    echo "sum of $num1 and $num2 is $sum"
}

# Calling functions
fun1 5 10
fun2 20 25
```
- `local` - Creates function-scoped variable
- `$1, $2` - Function parameters
- Two syntax styles available

---

## Command-Line Arguments

### Argument Handling (args_demo.sh)
```bash
echo "No.of arguments passed - $#"
echo "All the arguments are = $@"
echo "first argument is $1"
echo "second argument is $2"
```

**Special Variables:**
- `$#` - Number of arguments
- `$@` - All arguments as separate strings
- `$*` - All arguments as single string
- `$1, $2, $3...` - Individual arguments
- `$0` - Script name
- `$?` - Exit status of last command

---

## Usage

### Make Script Executable
```bash
chmod +x script_name.sh
```

### Run Script
```bash
./script_name.sh
```

### Run with Arguments
```bash
./args_demo.sh arg1 arg2
```

---

## Quick Tips

- Always quote variables: `"$variable"` to handle spaces
- Use `set -e` to exit on error
- Use `set -x` for debugging (prints commands)
- Check exit status: `if [ $? -eq 0 ]`
- Test scripts with `bash -n script.sh` (syntax check)

---

## Requirements

- Bash shell (version 3.0+)
- Unix-like environment (Linux, macOS, WSL)
