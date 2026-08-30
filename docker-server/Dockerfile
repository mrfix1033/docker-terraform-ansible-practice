FROM ubuntu:rolling

RUN apt-get update && apt-get install -y openssh-server iptables
RUN echo 'root:password' | chpasswd
RUN echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config

RUN wget https://download.docker.com/linux/ubuntu/dists/resolute/pool/stable/amd64/containerd.io_2.3.4-1~ubuntu.26.04~resolute_amd64.deb \
https://download.docker.com/linux/ubuntu/dists/resolute/pool/stable/amd64/docker-buildx-plugin_0.32.0-1~ubuntu.26.04~resolute_amd64.deb \
https://download.docker.com/linux/ubuntu/dists/resolute/pool/stable/amd64/docker-ce-cli_29.7.2-1~ubuntu.26.04~resolute_amd64.deb \
https://download.docker.com/linux/ubuntu/dists/resolute/pool/stable/amd64/docker-ce_29.7.2-1~ubuntu.26.04~resolute_amd64.deb

RUN dpkg -i containerd.io_2.3.4-1~ubuntu.26.04~resolute_amd64.deb \
docker-buildx-plugin_0.32.0-1~ubuntu.26.04~resolute_amd64.deb \
docker-ce-cli_29.7.2-1~ubuntu.26.04~resolute_amd64.deb \
docker-ce_29.7.2-1~ubuntu.26.04~resolute_amd64.deb

ENTRYPOINT /usr/sbin/sshd -D
