#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s FILE [SIGNATURE_FILE]\n' "${0##*/}" >&2
  printf 'Creates an ASCII-armored detached GPG signature. Requires an existing GPG signing key.\n' >&2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 2
fi

input_file=$1
signature_file=${2:-"${input_file}.asc"}

if [[ ! -f "$input_file" ]]; then
  printf 'Error: input file does not exist or is not a regular file: %s\n' "$input_file" >&2
  exit 1
fi

if ! command -v gpg >/dev/null 2>&1; then
  printf 'Error: gpg is not installed or not on PATH.\n' >&2
  exit 1
fi

gpg --armor --detach-sign --output "$signature_file" -- "$input_file"
printf 'Signature created: %s\n' "$signature_file"
