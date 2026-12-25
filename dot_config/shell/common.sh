# ~/.config/shell/common.sh — shared aliases for bash + zsh.
# Sourced from both ~/.bashrc and ~/.zshrc (managed by chezmoi).

# micromamba / conda
alias mamba=micromamba
alias conda=micromamba
alias ma='mamba activate'
alias mi='mamba install -y'

# rsync copy (machine-specific `move` lives in each shell rc)
alias copy='rsync -avzh --progress'

# Modern `ls` via eza.
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons -F -H --group-directories-first --git -1'
fi
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Claude Code. Both bypass permissions; they differ only in the model, and the model
# is what the weekly plan limit is actually metered on: Fable may draw at most 50% of
# the weekly allowance, Opus draws from the same pool with no sub-cap. Keeping them as
# two names means reaching for Fable is a deliberate act, not the default.
# `cc` names Opus 5.6 by its full id, because the `opus` shorthand still resolves to 5.5
# (Claude Code 2.1.358, 2026-12-25); `[1m]` is the 1M-context variant. Effort is pinned
# to high here too, so it doesn't depend on settings.json's per-model effortLevel.
alias cc="claude --dangerously-skip-permissions --model 'claude-opus-5-6[1m]' --effort high"
alias ccf='claude --dangerously-skip-permissions --model fable'

# DeepSeek Harness (dsh), the Claude Code budget fallback. Like cc: no arguments opens the
# interactive session (the web UI), arguments run one headless task and print the answer.
# The model — Qwen 3.8 on the workstation's vLLM, or GLM 5.3 Flash via OpenRouter — is picked
# in the UI's model menu and saved to ~/.dsh/settings.yaml, which headless turns follow too.
# Named dsx, not ds or dsh: `dsh` is also a Debian package (dancer's/distributed shell) and
# `dh` is debhelper's, so a two-letter name would collide the day this runs on Linux.
dsx() {
  if [ $# -eq 0 ]; then
    dsh --profile web --port 3080
  else
    dsh --profile headless "$@"
  fi
}
