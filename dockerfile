FROM ubuntu:22.04

# Evitar prompts interactivos durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar e instalar SSH server y sudo
RUN apt-get update && \
    apt-get install -y openssh-server sudo python3 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Crear el directorio para SSH
RUN mkdir /var/run/sshd

# Crear usuario ansible con password ansible
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd

# Dar privilegios sudo sin password al usuario ansible
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Permitir login con password en SSH
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Exponer puerto SSH
EXPOSE 22

# Iniciar SSH server
CMD ["/usr/sbin/sshd", "-D"]
