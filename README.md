# software-development-study

Unix 셸과 리눅스 명령줄 도구를 직접 쳐 보면서 공부하는 개인 스터디 저장소.
주제마다 폴더 하나에 문제, 답안, 연습용 파일 생성 스크립트를 함께 둔다.

## 주제

| 폴더 | 내용 |
|---|---|
| [`shell/`](shell/) | 확장, 따옴표, 환경 변수, 리다이렉션, 파이프, 반복문 |
| [`filesystem/`](filesystem/) | 파일 종류, 권한과 특수 비트, 하드·심볼릭 링크, atime·mtime·ctime |
| [`toolset/`](toolset/) | `find`, `grep` 과 정규식, `sort`, `uniq`, `cut`, `join` 조합하기 |
| [`one-liners/`](one-liners/) | 한 줄 명령을 읽고 결과 예상하기 |

## 실행

macOS 의 기본 명령은 BSD 계열이라 옵션이 조금 다르다. 그래서 Docker 로 만든 데비안 안에서 실습한다.

```bash
./lab.sh              # 컨테이너 들어가기 (처음 한 번은 이미지 빌드)

play toolset          # 연습용 파일을 만들고 그 폴더로 이동
check toolset         # 전체 채점
check toolset q01     # 한 문제만 채점
```

`play` 는 폴더를 매번 새로 만든다. 마음껏 망가뜨려도 된다.

## 원칙

- 답은 직접 쓴다. `answers.sh` 의 `todo` 를 지우고 채운다.
- one-liner 와 실험은 예상을 먼저 적고 실행한다.
- 막히면 검색보다 `man` 을 먼저 본다.
