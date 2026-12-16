#!/usr/bin/env bash
# Run with dbus-run-session and a new state directory.
set -euo pipefail

test "$#" -eq 3
pipewire=$1
wireplumber=$2
state=$3
mkdir -m 700 "$state"
mkdir -m 700 "$state/home" "$state/runtime" "$state/config"
export HOME="$state/home" XDG_RUNTIME_DIR="$state/runtime"
export XDG_CONFIG_HOME="$state/config" PIPEWIRE_RUNTIME_DIR="$state/runtime"
export PATH="$pipewire/bin:$wireplumber/bin:$PATH" LC_ALL=C.UTF-8
unset PIPEWIRE_REMOTE PIPEWIRE_CONFIG_DIR PIPEWIRE_CONFIG_NAME LD_LIBRARY_PATH
unset WIREPLUMBER_CONFIG_DIR
test -n "${DBUS_SESSION_BUS_ADDRESS:-}"

pipewire_pid=
wireplumber_pid=
record_pid=
cleanup() {
    local code=$?
    for pid in "$record_pid" "$wireplumber_pid" "$pipewire_pid"; do
        if [ -n "$pid" ]; then
            kill "$pid" 2>/dev/null || true
            wait "$pid" 2>/dev/null || true
        fi
    done
    printf '%s\n' "$code" > "$state/runtime.exit"
}
trap cleanup EXIT

pipewire > "$state/pipewire.log" 2>&1 &
pipewire_pid=$!
for attempt in {1..100}; do
    [ ! -S "$XDG_RUNTIME_DIR/pipewire-0" ] || break
    kill -0 "$pipewire_pid"
    sleep 0.1
done
test -S "$XDG_RUNTIME_DIR/pipewire-0"
wireplumber > "$state/wireplumber.log" 2>&1 &
wireplumber_pid=$!
for attempt in {1..100}; do
    kill -0 "$wireplumber_pid"
    if wpctl status > "$state/status.log" 2>&1; then break; fi
    sleep 0.1
done
wpctl status > "$state/status.log" 2>&1
pw-cli info 0 > "$state/core.log" 2>&1
pw-cli create-node adapter '{ "factory.name": "support.null-audio-sink", "node.name": "securityops-test-sink", "media.class": "Audio/Sink", "object.linger": true, "audio.position": [ "FL", "FR" ] }' > "$state/create-sink.log" 2>&1

python3 - "$state/input.wav" <<'PY'
import math
from pathlib import Path
import struct
import sys
import wave

samples = bytearray()
for index in range(36000):
    value = round(6000 * math.sin(2 * math.pi * 440 * index / 48000))
    samples.extend(struct.pack("<hh", value, value))
with wave.open(str(Path(sys.argv[1])), "wb") as output:
    output.setnchannels(2)
    output.setsampwidth(2)
    output.setframerate(48000)
    output.writeframes(samples)
PY

pw-record --target=securityops-test-sink --rate=48000 --channels=2 --format=s16 --properties='{ "stream.capture.sink": true }' "$state/capture.wav" > "$state/record.log" 2>&1 &
record_pid=$!
sleep 0.5
kill -0 "$record_pid"
pw-play --target=securityops-test-sink "$state/input.wav" > "$state/play.log" 2>&1
sleep 0.3
kill -0 "$record_pid"
kill -INT "$record_pid"
code=0
wait "$record_pid" || code=$?
record_pid=
printf '%s\n' "$code" > "$state/record.exit"
# pw-cat succeeds only after draining. Interrupted capture returns failure;
# preserve that status and check the recorded samples after our requested signal.
test "$code" -eq 0 || test "$code" -eq 1 || test "$code" -eq 130
test ! -s "$state/record.log"
kill -0 "$pipewire_pid"
kill -0 "$wireplumber_pid"

python3 - "$state/capture.wav" > "$state/audio.log" <<'PY'
import struct
import sys
import wave

with wave.open(sys.argv[1], "rb") as recording:
    assert recording.getnchannels() == 2
    assert recording.getsampwidth() == 2
    assert recording.getframerate() == 48000
    assert recording.getcomptype() == "NONE"
    frames = recording.getnframes()
    assert frames >= 24000, frames
    samples = [sample[0] for sample in struct.iter_unpack("<h", recording.readframes(frames))]
peak = max(map(abs, samples))
active = sum(abs(sample) >= 500 for sample in samples)
assert 1000 <= peak <= 7000, peak
assert active >= 8000, active
print(f"PASS: captured {frames} stereo frames through the virtual sink; peak={peak}, active={active}.")
PY
