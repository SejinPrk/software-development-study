#!/usr/bin/env bash
# 실습용 리눅스 컨테이너에 들어간다. 처음 한 번은 이미지를 만드느라 몇 분 걸린다.
set -e

repo="$(cd "$(dirname "$0")" && pwd)"
image=softdev-lab

if ! docker info >/dev/null 2>&1; then
    echo "Docker 가 꺼져 있다. colima 를 쓴다면 'colima start' 후 다시 실행." >&2
    exit 1
fi

docker build --quiet --build-arg UID="$(id -u)" -t "$image" "$repo/env" >/dev/null
# 답안은 맥 에디터로 고치고, 컨테이너에서는 읽기만 한다.
exec docker run --rm -it --mount "type=bind,source=$repo,target=/study,readonly" "$image"
