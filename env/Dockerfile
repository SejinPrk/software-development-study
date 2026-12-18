# 실습용 리눅스. macOS 기본 명령은 BSD 계열이라 find -printf 같은 GNU 옵션이 없다.
FROM debian:bookworm

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      man-db manpages wamerican file less plocate procps bsdextrautils tree vim-tiny \
 && rm -rf /var/lib/apt/lists/*

# root 로 실습하면 권한 검사를 건너뛰므로 일반 유저를 만든다.
ARG UID=1000
RUN useradd --create-home --shell /bin/bash --uid "$UID" student
COPY --chown=student:student bashrc /home/student/.bashrc

ENV LANG=C.UTF-8 LC_ALL=C.UTF-8
USER student
WORKDIR /study
CMD ["bash"]
