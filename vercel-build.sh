#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if command -v flutter >/dev/null 2>&1; then
  FLUTTER_BIN="$(command -v flutter)"
else
  FLUTTER_ROOT="${FLUTTER_ROOT:-/tmp/flutter-sdk}"

  if [ ! -x "$FLUTTER_ROOT/bin/flutter" ]; then
    if [ -e "$FLUTTER_ROOT" ]; then
      echo "Flutter SDK directory $FLUTTER_ROOT exists but is incomplete." >&2
      exit 1
    fi

    git clone --depth 1 --branch stable \
      https://github.com/flutter/flutter.git "$FLUTTER_ROOT"
  fi

  export PATH="$FLUTTER_ROOT/bin:$PATH"
  FLUTTER_BIN="$FLUTTER_ROOT/bin/flutter"
fi

"$FLUTTER_BIN" config --enable-web
"$FLUTTER_BIN" pub get
"$FLUTTER_BIN" build web --release
