FROM ubuntu:22.04

RUN apt update && \
	apt install -y openssh-server sudo nano net-tools iputils-ping

RUN mkdir /var/run/sshd

# usuario vulnerable
RUN useradd -m student

RUN echo "student:student123" | chpasswd

RUN usermod -aG sudo student

COPY setup.sh /setup.sh
COPY backup.sh /opt/backup.sh
COPY note.txt /home/student/note.txt

RUN chmod +x /setup.sh
RUN chmod +x /opt/backup.sh

RUN chown student:student /home/student/note.txt

RUN echo "student ALL=(ALL) NOPASSWD: /opt/backup.sh" >> /etc/sudoers

EXPOSE 22

CMD ["/setup.sh"]
