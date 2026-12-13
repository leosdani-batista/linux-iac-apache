# Infraestrutura como Código (IaC) — Apache2

## Sobre o projeto

Projeto desenvolvido durante o Bootcamp Jornada DevOps com AWS - Impulso, da DIO.

O objetivo é automatizar o provisionamento de um servidor web Apache2 e a implantação de uma aplicação web em ambiente Linux, utilizando Bash Script.

## Tecnologias utilizadas

- Linux Debian
- Bash Script
- Apache2
- Git
- GitHub
- VirtualBox
- HTTP

## Funcionalidades

- Validação de privilégios administrativos.
- Atualização do sistema operacional.
- Instalação automatizada do Apache2, unzip e wget.
- Download da aplicação web.
- Extração dos arquivos.
- Publicação da aplicação em `/var/www/html/`.
- Inicialização e habilitação do serviço Apache2.
- Controle de erros durante o provisionamento.

## Arquitetura

```text
GitHub
   |
   | Download da aplicação
   v
Servidor Linux
   |
   | Bash Script
   v
Apache2
   |
   | HTTP - Porta 80
   v
Cliente Web
```

## Como executar

Clone o repositório:

```bash
git clone https://github.com/leosdani-batista/linux-iac-apache.git
cd linux-iac-apache
```

Valide a sintaxe do script:

```bash
bash -n iac_apache.sh
```

Conceda permissão de execução:

```bash
chmod +x iac_apache.sh
```

Execute com privilégios administrativos:

```bash
sudo ./iac_apache.sh
```

## Validação

Verifique o status do serviço:

```bash
systemctl status apache2
```

Teste a resposta HTTP:

```bash
curl -I http://localhost
```

Identifique o endereço IP do servidor:

```bash
hostname -I
```

Acesse o endereço IP do servidor através de um navegador.

## Conceitos praticados

- Infraestrutura como Código (IaC).
- Automação de infraestrutura.
- Administração de servidores Linux.
- Gerenciamento de pacotes e serviços.
- Implantação de aplicações web.
- Controle de versão.

## Limitações

O script foi desenvolvido para ambientes de laboratório baseados em Debian com system
