#!/usr/bin/env bash
# Runs WORDS once over each book and saves its whole output, so the library
# can be compared against it as often as needed without running Ada again.
#
#   capture.sh WORDS_BINARY ADA_DATA_DIR OUT_DIR BOOK.words...
#
# Writes OUT_DIR/<book>/:
#   tokens     the words fed, one per line, in book order (blank lines dropped)
#   ada.out    WORDS' stdout, untouched: a preamble, then one answer per token,
#              each ending at the next "=>" prompt
#   ada.err    WORDS' stderr
#   WORD.MDV, WORD.MOD   the settings WORDS ran with
#   info       binary, data, book and date, the binary's sha256, and the SOURCE
#              file beside the binary (what it was built from), if there is one
#   data.sha256  every data file WORDS ran with, by sha256
# The data directory is copied; the original is never touched.
set -euo pipefail

if (($# < 4)); then
    echo "usage: capture.sh WORDS_BINARY ADA_DATA_DIR OUT_DIR BOOK.words..." >&2
    exit 2
fi
words=$(realpath "$1")
data=$(realpath "$2")
out=$3
shift 3

# Settings the splitting and parsing rely on. Anything else stays as the data
# directory has it.
developer=(
    "PAUSE_IN_SCREEN_OUTPUT N" # a pager would eat the next word as RETURN
    "SHOW_DICTIONARY Y"        # GEN>/UNI> before each entry number
    "SHOW_DICTIONARY_LINE Y"   # the entry numbers
    "DO_PEARSE_CODES N"        # plain output
    "HAVE_STATISTICS_FILE N"
    "WRITE_STATISTICS_FILE N"
    "UPDATE_LOCAL_DICTIONARY N"
    "UPDATE_MEANINGS N"
)
modes=(
    "TRIM_OUTPUT Y"
    "HAVE_OUTPUT_FILE N"
    "WRITE_OUTPUT_TO_FILE N"
    "WRITE_UNKNOWNS_TO_FILE N"
)

line() { printf '%-34s%s\n' "$1" "$2"; }

for book in "$@"; do
    name=$(basename "$book" .words)
    dir=$out/$name
    mkdir -p "$out"
    mkdir "$dir" # never overwrite a capture
    work=$(mktemp -d)
    cp "$data"/* "$work"/

    mdv=$(cat "$work/WORD.MDV")
    for setting in "${developer[@]}"; do
        read -r key value <<<"$setting"
        if [[ $(grep -c "^$key " <<<"$mdv") != 1 ]]; then
            echo "WORD.MDV must hold $key exactly once" >&2
            exit 1
        fi
        mdv=$(sed "s/^$key .*/$(line "$key" "$value")/" <<<"$mdv")
    done
    printf '%s\n' "$mdv" >"$work/WORD.MDV"
    {
        if [[ -f $work/WORD.MOD ]]; then
            keys=$(printf '%s\n' "${modes[@]}" | cut -d' ' -f1 | paste -sd'|')
            grep -Ev "^($keys) " "$work/WORD.MOD" || true
        fi
        for setting in "${modes[@]}"; do
            read -r key value <<<"$setting"
            line "$key" "$value"
        done
    } >"$work/WORD.MOD.new"
    mv "$work/WORD.MOD.new" "$work/WORD.MOD"

    tr -d '\r' <"$book" | grep -v '^$' >"$dir/tokens"
    if grep -qv '^[A-Za-z]\+$' "$dir/tokens"; then
        echo "$book: tokens must be ASCII letters only" >&2
        exit 1
    fi
    cp "$work/WORD.MDV" "$work/WORD.MOD" "$dir"/
    {
        echo "words: $words"
        echo "data: $data"
        echo "book: $(realpath "$book")"
        echo "tokens: $(wc -l <"$dir/tokens")"
        echo "date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
        echo "words sha256: $(sha256sum "$words" | cut -d' ' -f1)"
        if [[ -f $(dirname "$words")/SOURCE ]]; then
            echo "source:"
            sed 's/^/  /' "$(dirname "$words")/SOURCE"
        fi
    } >"$dir/info"
    (cd "$work" && sha256sum -- *) >"$dir/data.sha256"

    # Two blank lines end WORDS.
    start=$SECONDS
    { cat "$dir/tokens"; printf '\n\n'; } |
        (cd "$work" && WHITAKERS_WORDS_DATADIR=. "$words") >"$dir/ada.out" 2>"$dir/ada.err"
    rm -rf "$work"
    echo "$name: $(wc -l <"$dir/tokens") tokens in $((SECONDS - start))s -> $dir"
done
