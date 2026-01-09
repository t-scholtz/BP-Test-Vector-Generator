FROM --platform=linux/amd64 ubuntu:22.04

RUN apt-get update && \
    apt-get install -y \
        wget \
        xz-utils \
        build-essential

RUN wget https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-U3j2p0n9zZ/9.3.1.2/msp430-gcc-9.3.1.2_linux64.tar.bz2 && \
    tar -xjf msp430-gcc-9.3.1.2_linux64.tar.bz2 && \
    mv msp430-gcc-9.3.1.2 /opt/msp430-gcc

ENV PATH="/opt/msp430-gcc/bin:${PATH}"
