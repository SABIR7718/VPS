FROM ubuntu:20.04
LABEL maintainer="wingnut0310 <wingnut0310@gmail.com>"

ENV LANG en_US.UTF-8
ENV LANGUAGE en_US:en

# Install ttyd and bash
RUN apt-get -y update && \
    apt-get install -y wget tar xz-utils build-essential cmake git libjson-c-dev libwebsockets-dev pkg-config bash && \
    git clone https://github.com/tsl0922/ttyd.git /tmp/ttyd && \
    cd /tmp/ttyd && \
    mkdir build && cd build && \
    cmake .. && make && make install && \
    cd / && rm -rf /tmp/ttyd && \
    apt-get purge -y build-essential cmake git && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

COPY /run_ttyd.sh /run_ttyd.sh
RUN chmod +x /run_ttyd.sh

EXPOSE 8080

CMD ["/bin/bash","/run_ttyd.sh"]