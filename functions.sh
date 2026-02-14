#!/bin/bash

function fun1 {
echo "my function 1"
local num1=$1
local num2=$2
let sum=$num1+$num2
echo "sum of $num1 and  $num2 is $sum"
}

fun2() {
echo "my function 2"
local num1=$1
local num2=$2
let sum=$num1+$num2
echo "sum of $num1 and  $num2 is $sum"
}

fun1 5 10
fun2 20 25
