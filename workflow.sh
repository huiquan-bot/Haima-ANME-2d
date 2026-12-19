#!/usr/bin/env bash
# Calculate ANME-2d percentages from SSU read counts using base R.
set -euo pipefail

root="$(cd -- "$(dirname -- "$0")" && pwd)"
example="$root/examples/counts.tsv"
script="$root/examples/relative_abundance.R"

usage() {
    printf '%s\n' 'Usage: bash workflow.sh [counts.tsv | --check | --help]'
}

if (( $# > 1 )); then
    usage >&2
    exit 2
fi

case "${1:-}" in
    -h|--help) usage ;;
    --check)
        observed="$(Rscript "$script" "$example")"
        expected="$(cat "$root/examples/expected.tsv")"
        if [[ "${observed//$'\r'/}" != "${expected//$'\r'/}" ]]; then
            printf '%s\n' 'Example output differs from examples/expected.tsv.' >&2
            exit 1
        fi
        printf '%s\n' 'Example output matches examples/expected.tsv.'
        ;;
    *) exec Rscript "$script" "${1:-$example}" ;;
esac
