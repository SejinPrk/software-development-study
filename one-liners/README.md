# One-liner 읽기

명령을 **실행하기 전에** 무엇이 나올지 먼저 적는다. 그다음 실행해서 비교한다.
틀린 예상은 지우지 않고 남겨 둔다.

실행 위치: `play toolset` 으로 만든 폴더

## 1. find + grep

```bash
find . -iname "*.txt" -exec egrep '.{81}' {} \;
```

- 한 문장으로:
- 예상:
- 실제:

## 2. 따옴표가 있을 때와 없을 때

```bash
find . -name "*.txt"
find . -name *.txt
```

- 한 문장으로:
- 예상:
- 실제:

## 3. 괄호와 AND / OR

```bash
find src \( -name "*.c" -o -name "*.h" \) -print
find src -name "*.c" -o -name "*.h" -print
```

- 한 문장으로:
- 예상:
- 실제:

## 4. 정렬 방식

```bash
find media -type f -printf "%s %f\n" | sort -r | head -n 1
find media -type f -printf "%s %f\n" | sort -rn | head -n 1
```

- 한 문장으로:
- 예상:
- 실제:

## 5. 정규식 앵커

```bash
egrep '^.{6}$' words.txt
egrep '.{6}' words.txt
```

- 한 문장으로:
- 예상:
- 실제:

## 6. 역참조

```bash
egrep '(.)\1' words.txt
```

- 한 문장으로:
- 예상:
- 실제:

## 7. sort 없는 uniq

```bash
cut -d' ' -f4 access.log | uniq -c
```

- 한 문장으로:
- 예상:
- 실제:

## 8. 남는 열

```bash
cut -d: -f2-4 --complement passwd.sample
```

- 한 문장으로:
- 예상:
- 실제:

## 9. 종료 코드

```bash
grep Plan9 history.txt && echo yes || echo no
echo $?
```

- 한 문장으로:
- 예상:
- 실제:

## 10. stderr 만 파이프로

```bash
ls words.txt nofile 3>&2 2>&1 1>&3 | wc -l
```

- 한 문장으로:
- 예상:
- 실제:

## 11. xargs

```bash
find docs -type f | wc -l
find docs -type f | xargs wc -l
```

- 한 문장으로:
- 예상:
- 실제:

## 12. 단어와 줄

```bash
for x in $(cat ids.txt); do echo "[$x]"; done
cat ids.txt | while read x; do echo "[$x]"; done
```

- 한 문장으로:
- 예상:
- 실제:
