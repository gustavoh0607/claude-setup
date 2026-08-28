#!/bin/bash
CWD_SANITIZED=$(python3 -c "import sys,re; print(re.sub(r'[^a-zA-Z0-9]', '-', '$(pwd)').lstrip('-'))" 2>/dev/null)
TOKEN_FILE="$HOME/.claude/context-tokens-cwd-${CWD_SANITIZED}.json"

if [ ! -f "$TOKEN_FILE" ]; then
    TOKEN_FILE="$HOME/.claude/context-tokens.json"
fi

if [ -f "$TOKEN_FILE" ]; then
    python3 -c "
import json
d = json.load(open('$TOKEN_FILE'))
pct = d['pct']
filled = round(pct / 10)
bar = '█' * filled + '░' * (10 - filled)
print(f'{bar} {pct}%')
" 2>/dev/null || echo "░░░░░░░░░░ --"
else
    echo "░░░░░░░░░░ --"
fi
