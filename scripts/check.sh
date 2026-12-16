#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

resolve=(pub get)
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

flutter "${resolve[@]}"
dart format --output=none --set-exit-if-changed packages examples/playground/{lib,test}
dart analyze --fatal-infos
for member in packages/{fluffy_desktop_core,fluffy_design,fluffy_window_manager,fluffy_desktop} examples/playground; do
  echo "Testing $member"
  (
    cd "$member"
    if [[ "$member" == packages/fluffy_desktop_core ]]; then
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
