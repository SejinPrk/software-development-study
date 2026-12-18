# Shell

셸이 명령을 실행하기 **전에** 하는 일(확장, 따옴표, 리다이렉션)과 명령을 이어 붙이는 방법.

연습: `play shell` · 채점: `check shell` · 답안: [`answers.sh`](answers.sh)

## 문제

| 번호 | 주제 | 할 일 |
|---|---|---|
| q01 | 파일 이름 확장 | `echo` 한 번으로 `.txt` 파일 이름 전부, 이어서 `.tex` 파일 이름 전부를 한 줄에 출력 |
| q02 | 명령 치환 | `.txt` 파일 개수를 세서 `txt files: 3` 형식으로 출력. 숫자를 직접 쓰지 않는다 |
| q03 | 따옴표 | `LAB` 변수를 써서 `$LAB = softdev` 출력. 왼쪽은 글자 그대로, 오른쪽은 변수 값 |
| q04 | 환경 변수 | `./show_mode` 가 `mode=[exam]` 을 출력하게 만들기. 스크립트는 고치지 않는다 |
| q05 | 리다이렉션 | `./noisy` 의 stdout 과 stderr 를 모두 `all.log` 에 저장. 화면에는 아무것도 안 나온다 |
| q06 | 리다이렉션 | `./noisy` 가 **stderr 로** 내보낸 줄 수만 출력 |
| q07 | 명령 목록 | `./ping_a` 가 성공하면 `a up`, 실패하면 `a down` 출력. `./ping_b` 도 같은 방식으로 |
| q08 | for | `.txt` 파일마다 `doc.txt: 5` 형식으로 줄 수 출력. 공백이 든 파일 이름도 있다 |
| q09 | while | `names.lst` 를 한 줄씩 읽어 `[Ken Thompson]` 형식으로 출력 |
| q10 | 프로세스 치환 | `old.lst` 와 `new.lst` 를 정렬해서 `diff`. 임시 파일은 만들지 않는다 |

## 실험

결과를 먼저 예상해서 적고, 그다음 실행한다.

**1. 리다이렉션 순서**

| 명령 | 화면에 남는 것 (예상) | 실제 |
|---|---|---|
| `./noisy > f` | | |
| `./noisy 2>&1 > f` | | |
| `./noisy > f 2>&1` | | |

**2. 현재 폴더가 PATH 에 없는 이유**

```bash
mkdir /tmp/bad_dir && cd /tmp/bad_dir
printf '#!/bin/sh\necho "this is not ls"\n' > ls && chmod +x ls
ls                  # 예상:
PATH=.:$PATH
ls                  # 예상:
```

- 왜 위험한가:

**3. 같은 파일을 읽으면서 쓰기**

```bash
sort names.lst > names.lst
cat names.lst       # 예상:
```

- 이유:
