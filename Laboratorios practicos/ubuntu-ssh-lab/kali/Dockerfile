FROM kalilinux/kali-rolling

RUN echo "deb http://http.kali.org/kali kali-rolling main contrib non-free non-free-firmware" > /etc/apt/sources.list

RUN apt update && \
    apt install -y \
    nmap \
    hydra \
    net-tools \
    iputils-ping \
    openssh-client \
    nano

CMD ["/bin/bash"]