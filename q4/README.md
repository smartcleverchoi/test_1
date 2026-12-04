# 4. 홈 디렉터리의 로그 검색

저장소 최상위에서 `bash q4/run.sh`를 실행한다. `~/logs/`의 `app.log`, `error.log`와 `old_logs/app_old.log`를 만든다.

`find ~ -type f -name '*.log'`는 홈 전체에서 일반 파일을 검색한다. 작은따옴표를 사용해 패턴을 find에 전달한다. 같은 조건의 결과를 `wc -l`로 세며 홈에 원래 있던 로그도 개수에 포함된다.
