# 리눅스 셸 실습 1~5

오픈소스SW 개론 · Git/GitHub 개별 과제

[실습 결과 보고서 PDF](20223097_최영대.pdf)

각 문제는 기본 풀이에서 시작해 한 개의 기능을 추가했다. Debian GNU/Linux 13의 Bash에서 실행 후 결과를 확인했다.

| 문제 | 실행 명령 | 확인할 결과 |
| --- | --- | --- |
| [1. 디렉터리와 tar](q1/README.md) | `bash q1/run.sh` | 두 파일의 트리와 [tar 안의 항목](q1/mydir.tar) |
| [2. 복사와 단어 수](q2/README.md) | `bash q2/run.sh` | 마지막 두 줄과 10단어 |
| [3. 권한 변경](q3/README.md) | `bash q3/run.sh` | 소유자 읽기·실행 권한(500)과 [변경 이력](q3/change_log.txt) |
| [4. 로그 검색](q4/README.md) | `bash q4/run.sh` | 홈에 있는 로그 파일 경로와 총개수 |
| [5. 프로세스 검색](q5/README.md) | `bash q5/run.sh` | ssh 프로세스 행과 해당 PID 목록 |

## 실행 환경

리눅스 터미널에서 저장소의 최상위 폴더로 이동한 뒤 표의 명령을 실행한다. Bash, tree, GNU coreutils 및 findutils, tar, procps의 ps, grep, awk를 사용했다. 1~4번은 실행 계정 홈에 실습 파일을 만든다. 2번은 홈의 `original.txt`, `data.txt`, `backup.txt`를 사용하므로 이 세 이름을 실습에 사용할 수 있는 계정에서 실행한다.

3번은 권한 변경이 실제로 일어난 경우만 기록한다. 4번 결과는 홈에 원래 존재하던 로그에 따라 달라진다. 5번은 실행 중인 프로세스에 따라 PID와 행 수가 달라진다.

## 5번 결과 재현

ssh 프로세스가 없는 환경에서는 Bash에서 아래 명령을 차례로 실행해 잠시 대기하는 ssh 프로세스를 만들 수 있다. `-G`는 설정을 출력하는 옵션이며, 예제의 ssh는 표준 입력에서 설정을 기다린다.

```bash
coproc DEMO { exec ssh -G -F /dev/stdin localhost; }
bash q5/run.sh
ps -p "$DEMO_PID" -o pid=,comm=
kill "$DEMO_PID"
```

커밋 순서는 `git log --oneline --reverse`로 확인할 수 있다.
