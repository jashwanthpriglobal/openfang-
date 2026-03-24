#!/bin/sh
set -eu

OPENFANG_HOME="${OPENFANG_HOME:-/data}"
CONFIG_PATH="$OPENFANG_HOME/config.toml"
LISTEN_ADDR="${OPENFANG_LISTEN:-0.0.0.0:4200}"
DEFAULT_PROVIDER="${OPENFANG_DEFAULT_PROVIDER:-openai}"
DEFAULT_MODEL="${OPENFANG_DEFAULT_MODEL:-gpt-4o-mini}"
DEFAULT_API_KEY_ENV="${OPENFANG_DEFAULT_API_KEY_ENV:-OPENAI_API_KEY}"

mkdir -p "$OPENFANG_HOME" "$OPENFANG_HOME/data"

if [ ! -f "$CONFIG_PATH" ]; then
  cat >"$CONFIG_PATH" <<EOF
# Auto-generated on first container boot.
# Override by mounting your own /data/config.toml or by changing the
# OPENFANG_DEFAULT_* environment variables before first start.
api_listen = "$LISTEN_ADDR"

[default_model]
provider = "$DEFAULT_PROVIDER"
model = "$DEFAULT_MODEL"
api_key_env = "$DEFAULT_API_KEY_ENV"

[memory]
decay_rate = 0.05
EOF
fi

exec openfang "$@"
