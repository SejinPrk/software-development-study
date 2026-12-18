#!/usr/bin/env bash
# 사용법: ./check.sh <shell|filesystem|toolset> [q01 ...]
#
# 문제마다 연습 폴더를 새로 만들고 answers.sh 의 함수를 실행한다.
# 출력(과 파일 상태)의 해시를 expected.tsv 와 비교하므로 정답은 저장소에 없다.

repo="$(cd "$(dirname "$0")" && pwd)"
topic="$1"
shift

if [ -z "$topic" ] || [ ! -f "$repo/$topic/expected.tsv" ]; then
    echo "사용법: $0 <shell|filesystem|toolset> [q01 ...]" >&2
    exit 2
fi
if ! find --version 2>/dev/null | grep -q GNU; then
    echo "GNU 도구가 필요하다. ./lab.sh 로 들어가서 실행할 것." >&2
    exit 2
fi

export LC_ALL=C.UTF-8
work="$(mktemp -d /tmp/softdev-check.XXXXXX)" || exit 1
trap 'chmod -R u+rwx "$work" 2>/dev/null; rm -rf "$work"' EXIT

# 공백 개수와 앞의 ./ 는 무시한다. sorted 문제는 줄 순서도 무시한다.
normalize() {
    sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//; s#^\./##' |
        if [ "$1" = sorted ]; then LC_ALL=C sort; else cat; fi
}

pass=0 total=0
while IFS=$'\t' read -r id mode lines hash; do
    if [ $# -gt 0 ] && [[ " $* " != *" $id "* ]]; then continue; fi
    total=$((total + 1))

    pg="$work/$id"
    bash "$repo/$topic/setup.sh" "$pg" >/dev/null
    timeout 10 bash -c '
        todo() { exit 99; }
        source "$1/answers.sh"
        cd "$2" && "$3"
    ' _ "$repo/$topic" "$pg" "$id" </dev/null >"$work/out" 2>"$work/err"
    status=$?

    if [ "$status" -eq 99 ]; then
        echo "⬜ $id"
        continue
    fi

    # 파일 상태를 바꾸는 문제는 setup.sh 의 probe 함수가 결과를 확인한다.
    (
        source "$repo/$topic/setup.sh"
        cd "$pg" || exit
        if declare -F "probe_$id" >/dev/null; then "probe_$id"; fi
    ) >"$work/state" 2>&1

    got="$( { normalize "$mode" <"$work/out"; echo "--"; cat "$work/state"; } | sha256sum | cut -d' ' -f1)"
    if [ "$got" = "$hash" ]; then
        echo "✅ $id"
        pass=$((pass + 1))
    else
        echo "❌ $id"
        [ "$status" -eq 124 ] && echo "   10초 넘게 안 끝남"
        echo "   내 출력 $(wc -l <"$work/out")줄 (기대 ${lines}줄)"
        head -n 5 "$work/out" | sed 's/^/   | /'
        head -n 3 "$work/err" | sed 's/^/   ! /'
        if [ -s "$work/state" ]; then sed 's/^/   상태: /' "$work/state"; fi
    fi
done <"$repo/$topic/expected.tsv"

echo
echo "$topic: $pass / $total"
[ "$pass" -eq "$total" ]
