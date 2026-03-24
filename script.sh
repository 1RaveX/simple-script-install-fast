#!/bin/bash

set -e

echo "[+] Actualizando sistema..."
sudo apt update && sudo apt upgrade -y

echo "[+] Instalando dependencias base..."
sudo apt install -y \
    git curl wget build-essential \
    python3 python3-pip python3-venv \
    net-tools dnsutils unzip

echo "[+] Instalando herramientas de red..."
sudo apt install -y \
    nmap masscan netcat-traditional tcpdump

echo "[+] Instalando herramientas de fuzzing web..."
sudo apt install -y gobuster

echo "[+] Configurando entorno Python..."
python3 -m venv ~/pentest-env
source ~/pentest-env/bin/activate
pip install --upgrade pip
pip install wfuzz

echo "[+] Instalando Go..."
sudo apt install -y golang

echo "[+] Configurando PATH de Go..."
echo 'export PATH=$PATH:~/go/bin' >> ~/.bashrc
export PATH=$PATH:~/go/bin

echo "[+] Instalando herramientas de subdominios..."
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest

echo "[+] Instalando httpx (para validar hosts)..."
go install github.com/projectdiscovery/httpx/cmd/httpx@latest

echo "[+] Instalación completada 🚀"

echo ""
echo "Herramientas clave instaladas:"
echo "- nmap / masscan → escaneo"
echo "- subfinder → subdominios"
echo "- httpx → ver hosts vivos"
echo "- gobuster / wfuzz → fuzzing"
echo ""
echo "[!] Activa Python env cuando lo uses:"
echo "source ~/pentest-env/bin/activate"
