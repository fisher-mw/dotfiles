#!/bin/sh
# Tests for bin/dev. Uses its own tmux server and stand-in programs, so it does
# not touch your open projects. Run: sh tests/dev.sh
set -eu
here=$(cd "$(dirname "$0")/.." && pwd -P)
tmp=$(cd "$(mktemp -d)" && pwd -P)
unset TMUX
export HOME="$tmp" TMUX_TMPDIR="$tmp" XDG_CONFIG_HOME="$tmp/config" PATH="$tmp/bin:$PATH" TERM=xterm-256color
trap 'tmux kill-server 2>/dev/null || true; rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/config/tmux" "$tmp/config/dev" "$tmp/code/app" "$tmp/other/app" "$tmp/school/hw"
touch "$tmp/school/.noai"
# A login shell would put the real programs ahead of the stand-ins
echo 'set -g default-command /bin/sh' >"$tmp/config/tmux/tmux.conf"
for p in nvim opencode claude; do
  printf '#!/bin/sh\necho stand-in-%s\nexec sleep 60\n' "$p" >"$tmp/bin/$p"
  chmod +x "$tmp/bin/$p"
done
echo 'DEV_AGENT="opencode"' >"$tmp/config/dev/config"

fail=0
check() { # name, expected, actual
  if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: expected '$2', got '$3'"; fail=1; fi
}
# There is no terminal to attach to here, so attaching fails after the session is made
dev() { sh "$here/bin/dev" "$@" >"$tmp/out" 2>&1 </dev/null || true; }
status() { code=0; sh "$here/bin/dev" "$@" >/dev/null 2>&1 </dev/null || code=$?; echo "$code"; }
panes() { tmux list-panes -t "=$1:" 2>/dev/null | wc -l | tr -d ' '; }
sessions() { tmux list-sessions -F x 2>/dev/null | wc -l | tr -d ' '; }
started() { # session, agent: did the stand-in for this agent run in a pane?
  for _ in 1 2 3 4 5 6 7 8 9 10; do
    for id in $(tmux list-panes -t "=$1:" -F '#{pane_id}'); do
      if tmux capture-pane -p -t "$id" | grep -q "stand-in-$2"; then echo yes; return; fi
    done
    sleep 0.3
  done
  echo no
}

dev "$tmp/code/app"
check "default: three panes" 3 "$(panes app)"
check "default: starts opencode" yes "$(started app opencode)"
dev "$tmp/code/app"
check "reopening reuses the session" 1 "$(sessions)"
dev --agent claude "$tmp/code/app"
check "--agent: own session" 3 "$(panes app-claude)"
check "--agent: starts claude" yes "$(started app-claude claude)"
dev --agent=claude "$tmp/code/app"
check "--agent=name reuses it" 2 "$(sessions)"
dev --agent opencode "$tmp/code/app"
check "naming the default reuses its session" 2 "$(sessions)"
dev --no-ai "$tmp/code/app"
check "--no-ai: no agent pane" 2 "$(panes app-noai)"
dev --agent claude "$tmp/school/hw"
check ".noai beats --agent" 2 "$(panes hw-noai)"
check ".noai says so" 1 "$(grep -c 'agent is ignored' "$tmp/out")"
dev "$tmp/other/app"
check "same folder name: separate session" 5 "$(sessions)"
check "missing agent: error" 1 "$(status --agent nosuchagent "$tmp/code/app")"
check "--agent with no name: error" 2 "$(status --agent)"
check "unknown flag: error" 2 "$(status --nope)"
exit "$fail"
