# Filesystem

모든 것이 파일인 세계에서 파일의 종류, 권한, 링크, 시간.

연습: `play filesystem` · 채점: `check filesystem` · 답안: [`answers.sh`](answers.sh)

## 문제

| 번호 | 주제 | 할 일 |
|---|---|---|
| q01 | 파일 종류 | `mystery/` 안에서 **진짜** PNG 파일의 경로를 `mystery/이름` 형식으로 출력. 확장자는 믿지 않는다 |
| q02 | 파일 권한 | `run.sh`: 나는 읽기·쓰기·실행, 그룹은 읽기·실행, 나머지는 아무것도 못 하게 |
| q03 | 폴더 권한 | `dropbox/`: 나는 전부, 그룹은 목록 보기와 들어가기, 나머지는 이름을 아는 파일에 접근만 되고 목록은 못 보게 |
| q04 | 특수 비트 | `shared/`: 누구나 파일을 만들 수 있지만 남의 파일은 못 지우게 (`/tmp` 처럼) |
| q05 | 특수 비트 | `team/`: 안에 만드는 새 파일이 폴더의 그룹을 물려받게. 나머지 권한은 그대로 |
| q06 | 하드 링크 | `original.txt` 에 `second.txt` 라는 두 번째 이름 붙이기 |
| q07 | 심볼릭 링크 | `links/latest` 가 `logs/app.log` 를 가리키게. `cat links/latest` 가 동작해야 한다 |
| q08 | 복사 | `old.txt` 를 `backup.txt` 로 복사하되 수정 시간을 유지 |
| q09 | fstab | `fstab.sample` 에서 일반 유저가 mount 할 수 있고, 부팅 때 자동으로 mount 되지 **않는** 줄만 출력 |

## 실험

**1. 세 가지 시간**

`stat old.txt` 로 확인한다. 바뀌는 칸에 O, 안 바뀌는 칸에 X 를 먼저 적고 실행한다.

| 명령 | atime | mtime | ctime |
|---|---|---|---|
| `cat old.txt` | | | |
| `cat old.txt` (바로 한 번 더) | | | |
| `echo hi >> old.txt` | | | |
| `chmod 600 old.txt` | | | |

- 두 번째 `cat` 의 결과가 그런 이유:

**2. 원본을 지우면**

```bash
echo hello > a
ln a hard
ln -s a soft
rm a
cat hard            # 예상:
cat soft            # 예상:
echo new > a
cat hard            # 예상:
cat soft            # 예상:
```

- 하드 링크와 심볼릭 링크의 차이를 한 문장으로:
