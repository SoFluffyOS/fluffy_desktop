#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

resolve=(pub get --enforce-lockfile)
web=false
linux=false
for argument in "$@"; do
  case "$argument" in
    --offline) resolve+=(--offline) ;;
    --build-web) web=true ;;
    --build-linux) linux=true ;;
    *) echo "Usage: $0 [--offline] [--build-web] [--build-linux]" >&2; exit 2 ;;
  esac
done

if [[ ! -f packages/sofluffy_ui/pubspec.yaml ]]; then
  echo "Initialize the sofluffy_ui submodule first. Run git submodule update --init --recursive." >&2
  exit 1
fi
# Check owned sources only. Build folders can contain links to the SDK cache.
if grep -rinE 'material_ui|cupertino_ui|package:flutter/(material|cupertino)|uses-material-design[[:space:]]*:[[:space:]]*true' \
  --include='*.dart' --include=pubspec.yaml pubspec.yaml packages/fluffy_*/{lib,test,pubspec.yaml} examples/playground/{lib,test,pubspec.yaml}; then
  echo "Use sofluffy_ui for desktop controls." >&2
  exit 1
fi
screenshots=$(find docs -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \))
if [[ -n "$screenshots" ]]; then
  printf 'Save documentation screenshots as WebP.\n%s\n' "$screenshots" >&2
  exit 1
fi

flutter "${resolve[@]}"
dart format --output=none --set-exit-if-changed packages/fluffy_* examples/playground/{lib,test}
dart analyze --fatal-infos
for member in packages/{fluffy_desktop_core,fluffy_local_files,fluffy_design,fluffy_window_manager,fluffy_desktop} examples/playground; do
  echo "Testing $member"
  (
    cd "$member"
    if [[ "$member" == packages/fluffy_desktop_core || "$member" == packages/fluffy_local_files ]]; then
      flutter pub run test --reporter expanded
    else
      flutter test --no-pub --reporter expanded
    fi
  )
done

cd examples/playground
if $web; then
  flutter build web --release --no-pub --no-web-resources-cdn --no-wasm-dry-run
fi
if $linux; then
  flutter build linux --release --no-pub
fi
