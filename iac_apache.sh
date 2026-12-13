
#!/bin/bash

set -e

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

# Configuração para execução não interativa
export DEBIAN_FRONTEND=noninteractive
export NEEDRESTART_MODE=a

# Validação de privilégios
if [ "$EUID" -ne 0 ]; then
    echo "Execute este script como root."
    exit 1
fi

echo "Atualizando o servidor..."

apt-get update
apt-get upgrade -y \
    -o Dpkg::Options::="--force-confdef" \
    -o Dpkg::Options::="--force-confold"

echo "Instalando os pacotes necessários..."

apt-get install apache2 unzip wget -y

echo "Baixando a aplicação..."

cd /tmp

wget -O linux-site-dio.zip https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

echo "Extraindo os arquivos..."

unzip -o linux-site-dio.zip

echo "Publicando a aplicação..."

cp -rf /tmp/linux-site-dio-main/. /var/www/html/

echo "Configurando o serviço Apache2..."

systemctl enable --now apache2

echo "Provisionamento concluído com sucesso!"
