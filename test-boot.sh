#!/bin/sh
# NIAH POSIX guest install-test bootstrap (served to Linux / GhostBSD as boot.sh).
# Downloads install.sh from the host test server, runs it unattended with --yes,
# collects a result, and uploads it back to the host.
set -u
BASE='@@BASE@@'
VM_NAME='@@VMNAME@@'
TEST_ID='@@TESTID@@'
GUEST_OS='@@GUESTOS@@'
TIMEOUT='@@TIMEOUTSEC@@'
WORK="${TMPDIR:-/tmp}/niah-install-test"
rm -rf "$WORK"
mkdir -p "$WORK" || exit 1
PATH="$PATH:/usr/local/bin:/opt/homebrew/bin:/usr/local/sbin"
export PATH

download_file() {
    url=$1
    dest=$2
    if command -v curl >/dev/null 2>&1; then
        if curl -fsSL --retry 2 -o "$dest" "$url" >/dev/null 2>&1; then return 0; fi
    fi
    if command -v wget >/dev/null 2>&1; then
        if wget -qO "$dest" "$url" >/dev/null 2>&1; then return 0; fi
    fi
    if command -v fetch >/dev/null 2>&1; then
        if fetch -q -o "$dest" "$url" >/dev/null 2>&1; then return 0; fi
    fi
    return 1
}

echo "NIAH_TEST downloading installer from $BASE"
if ! download_file "$BASE/install.sh" "$WORK/install.sh"; then
    echo "NIAH_TEST_ERROR could not download install.sh"
    exit 1
fi
if ! download_file "$BASE/test-report-posix.py" "$WORK/test-report-posix.py"; then
    echo "NIAH_TEST_ERROR could not download test-report-posix.py"
    exit 1
fi

started=$(date +%s)
echo "NIAH_TEST running installer: sh install.sh --yes"
( cd "$WORK" && sh "$WORK/install.sh" --yes ) > "$WORK/install.out" 2>&1 < /dev/null &
inst_pid=$!
waited=0
timed_out=0
while kill -0 "$inst_pid" 2>/dev/null; do
    if [ "$waited" -ge "$TIMEOUT" ]; then
        timed_out=1
        kill "$inst_pid" 2>/dev/null
        sleep 1
        kill -9 "$inst_pid" 2>/dev/null
        break
    fi
    sleep 1
    waited=$((waited + 1))
done
if [ "$timed_out" = 1 ]; then
    rc=124
else
    wait "$inst_pid"
    rc=$?
fi
finished=$(date +%s)

PY=""
for candidate in python3 python; do
    if command -v "$candidate" >/dev/null 2>&1; then
        PY=$candidate
        break
    fi
done

if [ -n "$PY" ]; then
    "$PY" "$WORK/test-report-posix.py" \
        --base "$BASE" --vm "$VM_NAME" --test-id "$TEST_ID" \
        --guest-os "$GUEST_OS" --installer "sh install.sh --yes" \
        --log "$WORK/install.out" --exit-code "$rc" --timed-out "$timed_out" \
        --started "$started" --finished "$finished" --home "$HOME" --work "$WORK"
    exit $?
fi

echo "NIAH_TEST no Python available after installer; sending minimal failure result"
if [ "$timed_out" = 1 ]; then TIMED_JSON=true; else TIMED_JSON=false; fi
JSON="{\"test_id\":\"$TEST_ID\",\"vm\":\"$VM_NAME\",\"guest_os\":\"$GUEST_OS\",\"installer\":\"sh install.sh --yes\",\"exit_code\":$rc,\"timed_out\":$TIMED_JSON,\"installed\":false,\"installed_dir\":\"\",\"post_check\":\"no python available after installer\",\"post_check_ok\":false,\"started_at\":\"\",\"finished_at\":\"\",\"duration_s\":0,\"status\":\"fail\",\"output_tail\":[]}"
uploaded=0
if command -v curl >/dev/null 2>&1; then
    if curl -fsS -X POST -H 'Content-Type: application/json' --data-binary "$JSON" "$BASE/result/$TEST_ID" >/dev/null 2>&1; then
        uploaded=1
    fi
fi
if [ "$uploaded" = 0 ]; then
    B64=""
    if command -v base64 >/dev/null 2>&1; then
        B64="$(printf '%s' "$JSON" | base64 | tr -d '\r\n' | tr '+/' '-_' | tr -d '=')"
    elif command -v openssl >/dev/null 2>&1; then
        B64="$(printf '%s' "$JSON" | openssl base64 -A | tr '+/' '-_' | tr -d '=')"
    fi
    if [ -n "$B64" ]; then
        URL="$BASE/result/$TEST_ID?data=$B64"
        if command -v curl >/dev/null 2>&1 && curl -fsS "$URL" >/dev/null 2>&1; then uploaded=1
        elif command -v wget >/dev/null 2>&1 && wget -qO /dev/null "$URL" >/dev/null 2>&1; then uploaded=1
        elif command -v fetch >/dev/null 2>&1 && fetch -q -o /dev/null "$URL" >/dev/null 2>&1; then uploaded=1
        fi
    fi
fi
if [ "$uploaded" = 1 ]; then
    echo "NIAH_TEST_RESULT status=fail exit_code=$rc uploaded=true"
    exit 0
fi
echo "NIAH_TEST_ERROR result upload failed"
exit 2
