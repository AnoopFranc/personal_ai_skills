#!/bin/bash
set -e

cd /home/user/personal_ai_skills

LOG=/home/user/personal_ai_skills/weekly-run.log
echo "[$(date)] Starting weekly routines" >> "$LOG"

claude --print "$(cat ~/.claude/commands/stocks.md)" >> "$LOG" 2>&1
echo "[$(date)] stocks done" >> "$LOG"

claude --print "$(cat ~/.claude/commands/weekly-learn.md)" >> "$LOG" 2>&1
echo "[$(date)] weekly-learn done" >> "$LOG"
