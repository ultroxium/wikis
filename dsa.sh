#!/usr/bin/env bash
# dsa.sh — Helper script for daily DSA logging

set -euo pipefail

TODAY=$(date +"%Y-%m-%d")
BASE="daily/$TODAY"

usage() {
  echo "Usage:"
  echo "  ./dsa.sh newday                  # create today's folder"
  echo "  ./dsa.sh addproblem <slug> <tags> <difficulty>"
  echo "    e.g., ./dsa.sh addproblem lc-0001-two-sum 'Array, Hashing' easy"
}

new_day() {
  if [ -d "$BASE" ]; then
    echo "❌ Folder $BASE already exists."
    exit 1
  fi

  mkdir -p "$BASE/problems" "$BASE/code/python" "$BASE/code/cpp"

  cat > "$BASE/README.md" <<MD
# Daily Log – $TODAY

## Plan
- Topic focus:
- Goals (3 max):

## Problems Solved
1. 

## Key Learnings
- 

## Revisions Needed
- 

## Time Spent
- Study: 
- Coding:
- Review:

## Reflection
- 
MD

  touch "$BASE/notes.md"
  echo "✅ Created new day: $BASE"
}

add_problem() {
  if [ $# -lt 3 ]; then
    echo "❌ Missing args for addproblem"
    usage
    exit 1
  fi

  SLUG=$1       # e.g., lc-0001-two-sum
  TAGS=$2       # e.g., "Array, Hashing"
  DIFF=$(echo "$3" | awk '{print toupper(substr($0,1,1)) substr($0,2)}')

  DIR="$BASE/problems/$SLUG"
  mkdir -p "$DIR/tests"

  # README
  cat > "$DIR/README.md" <<MD
# ${SLUG//-/ }

- **Slug:** $SLUG
- **Tags:** $TAGS
- **Difficulty:** $DIFF
- **Source:** 

## Problem (gist)
<write the core in 2–3 lines>

## Approaches
1) 
2) 
3) 

## My Solution(s)
- Python: [solution.py](./solution.py)
- C++: [solution.cpp](./solution.cpp)

## Complexity
- Time: 
- Space: 

## Notes
- 
MD

  # Stubs
  cat > "$DIR/solution.py" <<PY
def solve():
    # TODO: implement
    pass

if __name__ == "__main__":
    print(solve())
PY

  cat > "$DIR/solution.cpp" <<CPP
#include <bits/stdc++.h>
using namespace std;

int main() {
  // TODO: implement
  return 0;
}
CPP

  echo "✅ Added problem scaffold: $DIR"
}

# ------------------ MAIN ------------------
if [ $# -eq 0 ]; then
  usage
  exit 0
fi

CMD=$1
shift

case $CMD in
  newday) new_day ;;
  addproblem) add_problem "$@" ;;
  *) usage ;;
esac
