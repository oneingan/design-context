# Sourced by the repository checks. Each check declares the commands it uses.
require_tools() {
  local check=$1 cmd missing=0
  shift
  local -a packages=()
  for cmd in "$@"; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
      echo "error: $cmd is required on PATH for $check validation" >&2
      missing=1
    fi
    case "$cmd" in
      rg) packages+=(nixpkgs#ripgrep) ;;
      *)  packages+=("nixpkgs#$cmd") ;;
    esac
  done

  if (( missing )); then
    echo "hint: nix shell ${packages[*]} -c ./tooling/${0##*/}" >&2
    return 1
  fi
}
