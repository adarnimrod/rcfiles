#!/bin/sh
# Desktop notification when a prompt takes more than MIN_SECONDS.
# Usage: notify-long-prompt.sh start|stop, with the hook JSON on stdin.
# "start" runs on UserPromptSubmit, "stop" on Stop.

MIN_SECONDS=30

hook_input=$(cat)
session_id=$(printf '%s' "$hook_input" | jq -r '.session_id')
transcript=$(printf '%s' "$hook_input" | jq -r '.transcript_path')
project=$(basename "$(printf '%s' "$hook_input" | jq -r '.cwd')")
# One file per session, so parallel sessions don't share a start time.
start_file="${TMPDIR:-/tmp}/claude-prompt-start-$session_id"

# Latest /rename title, else the auto-generated one, else the project name.
# grep first so jq only parses the few title lines, not the whole transcript.
session_name() {
	grep -h -e '"type":"custom-title"' -e '"type":"ai-title"' "$transcript" 2>/dev/null |
		jq -rs '(map(select(.type == "custom-title")) | last | .customTitle)
			// (map(select(.type == "ai-title")) | last | .aiTitle)
			// empty'
}

case "$1" in
start)
	date +%s >"$start_file"
	;;
stop)
	[ -f "$start_file" ] || exit 0
	elapsed=$(($(date +%s) - $(cat "$start_file")))
	# Removed so a second Stop for the same prompt doesn't notify again.
	rm -f "$start_file"
	if [ "$elapsed" -gt "$MIN_SECONDS" ]; then
		name=$(session_name)
		notify-send -a "Claude Code" "Claude finished: ${name:-$project}" \
			"The prompt took ${elapsed}s."
	fi
	;;
esac
