#!/usr/bin/env bash
# Make (or take away) the short command that starts this office's agent.
#
#   ./make-command.sh <name>            make the command
#   ./make-command.sh --remove <name>   take it away when the office is closed
#
# The command is a small file in ~/.local/bin (or AGENT_BIN_DIR), not a shell
# alias: an alias reaches only terminals opened after it is added.
set -euo pipefail

# Underscores keep these functions apart from any name a command can have.
_die() { printf '%s\n' "$*" >&2; exit 1; }

# Set $found to what <name> is in a fresh interactive shell of the user's.
_look() {
  local out
  out="$("$shell" -ic "printf '\nFOUND=%s\n' \"\$(command -v $name)\"" </dev/null 2>/dev/null)" || true
  [[ $out == *FOUND=* ]] || _die "Could not ask $shell about $name: check its startup files."
  found="${out##*FOUND=}"
  found="${found%%$'\n'*}"
}

# The wrapper for the office at $1.
_wrapper() {
  printf '#!/usr/bin/env bash\n# Short command for the agent office in %s. Made by make-command.sh.\nexec %q "$@"\n' "$1" "$1/start-agent.sh"
}

# True when $1, a lookup of the name, is empty or is the target itself.
_free() { [[ -z $1 || ($1 == */* && $1 -ef $target) ]]; }

remove=
if [[ ${1-} == --remove ]]; then remove=1; shift; fi
[[ $# -eq 1 ]] || _die "Usage: ./make-command.sh [--remove] <name>"
name=$1
( LC_ALL=C; [[ $name =~ ^[a-z][a-z0-9-]*$ ]] ) || _die "Bad name '$name': use lowercase letters, digits and hyphens, starting with a letter."

office="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
[[ $office != *$'\n'* ]] || _die "The office path holds a line break: rename the folder."
bin="${AGENT_BIN_DIR:-$HOME/.local/bin}"
[[ $bin == /* ]] || bin="$PWD/$bin"
bin="${bin%/}"
target="$bin/$name"

# The file may be this office's wrapper, or a stale one: its office is gone.
ours=
stale=
if [[ -f $target && ! -L $target ]]; then
  if _wrapper "$office" | cmp -s - "$target"; then
    ours=1
  else
    old="$(sed -n '2s/^# Short command for the agent office in \(.*\)\. Made by make-command\.sh\.$/\1/p' "$target")" || old=
    if [[ -n $old && ! -e $old/start-agent.sh ]] && _wrapper "$old" | cmp -s - "$target"; then stale=1; fi
  fi
fi

if [[ -n $remove ]]; then
  [[ -n $ours$stale ]] || _die "Not removed: $target is not a command made for this office."
  rm -- "$target"
  echo "Removed: $target${stale:+ (made for an office that is gone: $old)}"
  exit 0
fi

case "$(basename -- "${SHELL:-bash}")" in
  bash | zsh) shell="${SHELL:-bash}" ;;
  *) shell=bash ;;
esac

[[ -n $ours$stale || (! -e $target && ! -L $target) ]] || _die "Name taken: $target exists and is not this office's command."
found="$(command -v "$name")" || found=
_free "$found" || _die "Name taken: $name is already a command ($found)."
_look
_free "$found" || _die "Name taken: $shell already knows $name ($found)."
[[ -z $ours ]] || echo "$name is already this office's command: testing it."
[[ -z $stale ]] || echo "Replacing the command of an office that is gone: $old"

mkdir -p -- "$bin"
tmp="$(mktemp "$bin/.$name.XXXXXX")"
_wrapper "$office" >"$tmp"
chmod 755 "$tmp"
mv -f -- "$tmp" "$target"

# By identity, not by spelling: a PATH entry may be a symlink or hold "..".
on_path=
IFS=: read -ra dirs <<<"$PATH"
for d in "${dirs[@]}"; do
  if [[ -n $d && $d -ef $bin ]]; then on_path=1; fi
done
if [[ -z $on_path ]]; then
  if [[ $bin == "$HOME/.local/bin" ]]; then
    line='export PATH="$HOME/.local/bin:$PATH"'
  else
    line="export PATH=$(printf '%q' "$bin"):\"\$PATH\""
  fi
  echo "Made $target, but $bin is not on PATH. Add this line to your shell's startup file, open a new terminal and run ./make-command.sh $name again to test it:"
  echo "  $line"
  exit 3
fi

found="$(env -u BASH_ENV bash --norc -c 'command -v "$1"' _ "$name" </dev/null)" || found=
[[ $found == */* && $found -ef $target ]] || _die "Test failed: a new bash finds '${found:-nothing}' for $name, not $target."
_look
[[ $found == */* && $found -ef $target ]] || _die "Test failed: a new $shell finds '${found:-nothing}' for $name, not $target."

# Built from pieces so the placeholder search does not report this script.
placeholder='{''{SHORT_COMMAND}''}'
charter="$office/AGENTS.md"
if [[ -f $charter ]] && grep -qF "$placeholder" "$charter"; then
  tmp="$(mktemp "$charter.XXXXXX")"
  cp -p -- "$charter" "$tmp" # keeps the file mode
  sed "s/$placeholder/$name/g" "$charter" >"$tmp"
  mv -f -- "$tmp" "$charter"
fi

note=
[[ $shell != *zsh ]] || note=" In zsh, if an open terminal says not found, type rehash there."
echo "Done: type $name in any terminal, the ones already open included.$note"
