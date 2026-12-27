FROM ubuntu:24.04
RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-server sudo python3 openssl \
    && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash hamada \
    && usermod --password "$(openssl passwd -6 "$(openssl rand -base64 32)")" hamada
RUN echo "hamada ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/hamada
RUN chmod 440 /etc/sudoers.d/hamada
ARG SSH_PUBLIC_KEY
RUN test -n "$SSH_PUBLIC_KEY" \
    && install -d -m 700 -o hamada -g hamada /home/hamada/.ssh \
    && printf '%s\n' "$SSH_PUBLIC_KEY" > /home/hamada/.ssh/authorized_keys \
    && chown hamada:hamada /home/hamada/.ssh/authorized_keys \
    && chmod 600 /home/hamada/.ssh/authorized_keys
RUN mkdir -p /run/sshd
EXPOSE 22 80
CMD ["/usr/sbin/sshd", "-D"]