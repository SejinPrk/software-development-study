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

    mkdir mystery
    echo 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==' |
        base64 -d >mystery/report.txt
    printf '#!/bin/sh\necho hello\n' >mystery/photo.png
    echo 'compressed notes' | gzip -n >mystery/data
    echo 'just text' >mystery/archive.gz

    printf '#!/bin/sh\necho running\n' >run.sh
    chmod 644 run.sh

    mkdir dropbox shared team links logs
    echo 'known name' >dropbox/known.txt
    chmod 700 dropbox
    chmod 755 shared
    chmod 775 team

    echo 'original content' >original.txt
    echo 'app started' >logs/app.log

    echo 'written long ago' >old.txt
    touch -d '2020-01-02 03:04:05 UTC' old.txt

    cat >fstab.sample <<'TAB'
/dev/sda1   /            ext4      defaults           0  1
/dev/sdb1   /mnt/pen     auto      user,noauto,exec   0  0
/dev/sdc1   /mnt/disk    ext4      user,auto          0  2
/dev/sr0    /mnt/cdrom   iso9660   noauto,ro          0  0
TAB
}

probe_q02() { stat -c '%A %n' run.sh; }
probe_q03() { stat -c '%A %n' dropbox; }
probe_q04() { stat -c '%A %n' shared; }
probe_q05() { stat -c '%A %n' team; }
probe_q06() {
    [ -L second.txt ] && echo 'second.txt 는 심볼릭 링크'
    [ original.txt -ef second.txt ] && echo '같은 파일'
    stat -c '링크 수 %h' original.txt
}
probe_q07() {
    [ -L links/latest ] && echo '심볼릭 링크'
    cat links/latest
}
probe_q08() { TZ=UTC stat -c '%y' backup.txt; }

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    setup "${1:?사용법: bash setup.sh /tmp/<폴더>}"
fi
