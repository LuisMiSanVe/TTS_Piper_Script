#!/bin/bash
WORDS="${WORDS:-3}"
PIPER_MODEL="${PIPER_MODEL:-}"
PIPER_RATE="${PIPER_RATE:-22050}"

if [[ -n "$PIPER_MODEL" && -f "$PIPER_MODEL" ]] && command -v piper >/dev/null && command -v aplay >/dev/null; then
    ENGINE="piper"
elif command -v spd-say >/dev/null; then
    ENGINE="spd-say"
else
    echo "Piper and spd-say are not installed." >&2
    echo "Install:  sudo pacman -S speech-dispatcher espeak-ng" >&2
    exit 1
fi

speak() {
    case "$ENGINE" in
        piper)   printf '%s\n' "$1" | piper --model "$PIPER_MODEL" --output-raw 2>/dev/null \
                     | aplay -q -r "$PIPER_RATE" -f S16_LE -t raw - ;;
        spd-say) spd-say -w "$1" ;;
    esac
}

FIFO="$(mktemp -u /tmp/tts_queue.XXXXXX)"
mkfifo "$FIFO"
exec 3<>"$FIFO"

(
    while IFS= read -r phrase <&3; do
        speak "$phrase"
    done
) &
WORKER=$!

cleanup() {
    kill "$WORKER" 2>/dev/null
    exec 3>&-
    rm -f "$FIFO"
    echo
    exit 0
}
trap cleanup INT TERM EXIT

queue() {
    [[ -n "${1//[[:space:]]/}" ]] && printf '%s\n' "$1" >&3
}

count_words() {
    local -a w
    read -ra w <<< "$1"
    echo "${#w[@]}"
}

clear
echo "Realtime TTS [$ENGINE] - reads every $WORDS words and the rest when pressing Enter (Ctrl+C to exit)"
echo

line=""
pending=""

while true; do
    IFS= read -rsn1 key

    case "$key" in
        "")
            queue "$pending"
            line=""; pending=""
            printf '\n'
            continue
            ;;
        $'\x7f'|$'\b')
            line="${line%?}"
            pending="${pending%?}"
            ;;
        $'\e')
            read -rsn2 -t 0.01 _
            continue
            ;;
        *)
            line+="$key"
            pending+="$key"
            if [[ "$key" == " " && $(count_words "$pending") -ge $WORDS ]]; then
                queue "$pending"
                pending=""
            fi
            ;;
    esac

    printf '\r\e[K> %s' "$line"
done
