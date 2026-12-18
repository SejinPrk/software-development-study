#!/usr/bin/env bash
# 사용법: bash setup.sh /tmp/<폴더>   연습용 파일을 새로 만든다.

setup() {
    # 폴더를 통째로 지우고 다시 만들기 때문에 /tmp 안에서만 동작한다.
    case "$1" in
        *..*) echo "경로에 .. 는 쓸 수 없다" >&2; exit 1 ;;
        /tmp/?*) ;;
        *) echo "/tmp 안의 폴더만 쓸 수 있다: $1" >&2; exit 1 ;;
    esac
    rm -rf "$1" && mkdir -p "$1" && cd "$1" || exit 1

    printf 'line %s\n' 1 2 3 4 5 >doc.txt
    printf 'line %s\n' 1 2 3 >quotes.txt
    printf 'line %s\n' 1 2 >'my notes.txt'
    echo '\section{Review}' >reviews.tex
    echo 'int main(void) { return 0; }' >foo.c

    printf '%s\n' 'Ken Thompson' 'Dennis Ritchie' 'Doug McIlroy' >names.lst
    printf '%s\n' vim gcc make git >old.lst
    printf '%s\n' git gdb vim make curl >new.lst

    cat >noisy <<'SH'
#!/bin/sh
echo "out 1"
echo "err 1" >&2
echo "out 2"
echo "err 2" >&2
echo "out 3"
SH
    printf '#!/bin/sh\necho "mode=[$MODE]"\n' >show_mode
    printf '#!/bin/sh\nexit 0\n' >ping_a
    printf '#!/bin/sh\nexit 1\n' >ping_b
    chmod +x noisy show_mode ping_a ping_b
}

probe_q05() { cat all.log; }
probe_q10() { echo "파일 개수 $(ls | wc -l)"; }

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    setup "${1:?사용법: bash setup.sh /tmp/<폴더>}"
fi
