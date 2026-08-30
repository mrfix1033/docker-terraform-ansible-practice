FROM ubuntu:rolling
RUN apt-get update && apt-get install -y openssh-server
RUN echo 'root:password' | chpasswd
ENTRYPOINT /usr/sbin/sshd -D
