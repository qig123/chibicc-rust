#!/bin/bash

COMPILER="./target/debug/mycc"
cargo build
assert() {
  expected="$1"
  input="$2"

  "$COMPILER" "$input" > tmp.s || exit
  
  gcc -static -o tmp tmp.s
  ./tmp
  actual="$?"

  if [ "$actual" = "$expected" ]; then
    echo "$input => $actual"
  else
    echo "$input => $expected expected, but got $actual"
    exit 1
  fi
}

assert 0 "0"
assert 42 "42"
assert 123 "123"

echo OK