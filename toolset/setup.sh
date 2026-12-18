#!/usr/bin/env bash
# 사용법: bash setup.sh /tmp/<폴더>   연습용 파일을 새로 만든다.

setup() {
    # 폴더를 통째로 지우고 다시 만들기 때문에 /tmp 안에서만 동작한다.
    case "$1" in
        *..*) echo "경로에 .. 는 쓸 수 없다" >&2; exit 1 ;;
        /tmp/?*) ;;
        *) echo "/tmp 안의 폴더만 쓸 수 있다: $1" >&2; exit 1 ;;
    esac
    umask 022
    rm -rf "$1" && mkdir -p "$1" && cd "$1" || exit 1

    mkdir -p docs media src tmp lines

    # 크기
    truncate -s 25M media/lecture.mp4
    truncate -s 11M media/backup.tar
    truncate -s 9M media/podcast.mp3
    truncate -s 300K media/cover.jpg

    # 문서
    echo a >docs/paper.pdf
    echo b >docs/SLIDES.PDF
    echo c >docs/figure.ps
    echo d >docs/pdf_list.txt
    echo e >docs/maps.zip

    # 소스
    printf '#ifndef A_H\n#define A_H\n#endif\n' >src/a.h
    printf '#ifndef B_H\n#define B_H\n#endif\n' >src/b.h
    printf '// TODO: free memory\nint a(void) {\n    return 1;\n}\n' >src/a.c
    printf 'int b(void) {\n    return 2;\n}\n' >src/b.c
    printf '#include "a.h"\n\nint main(void) {\n    // TODO: parse argv\n    return 0;\n}\n' >src/main.c
    chmod 600 src/a.h src/b.h

    # 임시 파일
    head -c 120 /dev/zero >tmp/session.old
    head -c 45 /dev/zero >tmp/cache.old
    head -c 800 /dev/zero >tmp/today.tmp

    # 줄 길이 80, 81, 100
    printf '%080d\n' 0 >lines/exactly80.txt
    printf '%081d\nshort line\n' 0 >lines/exactly81.TXT
    printf 'short line\n%0100d\n' 0 >lines/long.txt
    printf '%0100d\n' 0 >lines/long.log

    cat >history.txt <<'TXT'
In 1969 a small team started a new system on a PDP-7.
The name Unix began as a pun on Multics.
By 1973 most of the kernel was written in C.
Early UNIX licenses came with no support.
The GNU project was announced in 1983.
A student released the linux kernel in 1991.
The same year, 1991, also saw the first web site.
One archive counted 18000 messages about it.
Kernel 2.6.30 changed how atime works.
TXT

    cat >words.txt <<'TXT'
script
antidisestablishmentarianism
street
user's
cryptography
secret
interdenominational
shell
strict
authentication
stream
it's
electroencephalograph
pipe
incomprehensible
scripts
uncharacteristically
sprint
kernel
cryptographer
developer's
characteristically
filter
counterrevolutionaries
confidentiality
grep
interdisciplinary
sort
TXT

    cat >access.log <<'TXT'
10.0.0.5 GET /index.html 200
10.0.0.9 GET /login 200
10.0.0.5 GET /style.css 200
192.168.1.20 POST /login 403
192.168.1.20 POST /login 403
10.0.0.5 GET /notes 200
192.168.1.20 POST /login 403
172.16.0.3 GET /index.html 200
192.168.1.20 POST /login 403
10.0.0.9 GET /notes 404
192.168.1.20 POST /login 200
TXT

    printf '%s\n' nora ivo lena paul rosa emil >enrolled.txt
    printf '%s\n' rosa ivo guest paul >submitted.txt

    cat >passwd.sample <<'TXT'
root:x:0:0:root:/root:/bin/bash
daemon:x:1:1:daemon:/usr/sbin:/usr/sbin/nologin
nora:x:1001:1001:Nora:/home/nora:/bin/zsh
ivo:x:1002:1002:Ivo:/home/ivo:/bin/bash
TXT

    printf '%s\n' '103 lena' '101 nora' '104 paul' '102 ivo' >ids.txt
    printf '%s\n' '104 12' '101 17' '103 15' >grades.txt

    # 시간은 마지막에 맞춘다
    find . -type f -exec touch -d '3 days ago' {} +
    touch -d '10 minutes ago' src/main.c
    touch -d '25 minutes ago' docs/figure.ps
    touch -d '50 minutes ago' src/b.c
    touch -d '10 days ago' tmp/session.old
    touch -d '30 days ago' tmp/cache.old
}

probe_q05() { stat -c '%A %n' src/*; }

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    setup "${1:?사용법: bash setup.sh /tmp/<폴더>}"
fi
