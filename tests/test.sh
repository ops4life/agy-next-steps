#!/bin/sh
# Parser self-check: sh tests/test.sh
s="$(dirname "$0")/../tmux/next-step.sh"
screen='  next:
  1. old suggestion
> hello
  Done.
  next:
  1. run fizz.py and verify its output   
  2. write unit tests for fizz.py and also cover the
     negative numbers
  3. commit;
─────────
>'
fail=0
check() {
  got=$(printf '%s\n' "$screen" | sh "$s" --pick "$1")
  [ "$got" = "$2" ] || { echo "FAIL $1: [$got] != [$2]"; fail=1; }
}
check 1 'run fizz.py and verify its output'
check 2 'write unit tests for fizz.py and also cover the negative numbers'
check 3 'commit'
screen='no list here
1. not a suggestion'
check 1 ''
[ $fail = 0 ] && echo ok
exit $fail
