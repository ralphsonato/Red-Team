#!/bin/bash

set -e

RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
NC='\033[0m'

INSTALL_DIR="$HOME/recon-toolkit/bin"

banner() {
  echo -e "${RED}[r/]${NC} ${CYAN}ralph.sonato${NC} recon-toolkit"
  echo -e "${RED}────────────────────────────────────${NC}"
}

banner
echo "[+] Instalando ferramentas em $INSTALL_DIR..."
echo ""

mkdir -p "$INSTALL_DIR"
cd "$INSTALL_DIR"

# Busca a versão mais recente de um release no GitHub (sem depender de jq)
latest_version() {
  local repo="$1"
  local response
  response=$(curl -s -H "User-Agent: recon-toolkit" "https://api.github.com/repos/$repo/releases")
  local version
  version=$(echo "$response" | grep -oP '"tag_name":\s*"v?\K[^"]+' | head -n 1 || true)
  if [ -z "$version" ]; then
    echo -e "${RED}[!] Não consegui resolver a versão mais recente de ${repo}.${NC}" >&2
    echo -e "${RED}[!] Resposta da API:${NC}" >&2
    echo "$response" | head -n 5 >&2
    exit 1
  fi
  echo "$version"
}

# ProjectDiscovery: {tool}_{versão}_linux_amd64.zip
install_pd_tool() {
  local tool="$1"
  local repo="projectdiscovery/$tool"
  echo -e "${CYAN}[+] Instalando ${tool}...${NC}"
  local version
  version=$(latest_version "$repo")
  wget -q --show-progress \
    "https://github.com/$repo/releases/download/v${version}/${tool}_${version}_linux_amd64.zip" \
    -O "${tool}.zip"
  unzip -o "${tool}.zip" > /dev/null
  chmod +x "$tool"
  rm -f "${tool}.zip" LICENSE.md README.md
}

# tomnomnom: {tool}-linux-amd64-{versão}.tgz
install_tnn_tool() {
  local tool="$1"
  local repo="tomnomnom/$tool"
  echo -e "${CYAN}[+] Instalando ${tool}...${NC}"
  local version
  version=$(latest_version "$repo")
  wget -q --show-progress \
    "https://github.com/$repo/releases/download/v${version}/${tool}-linux-amd64-${version}.tgz" \
    -O "${tool}.tgz"
  tar -xzf "${tool}.tgz"
  chmod +x "$tool"
  rm -f "${tool}.tgz" LICENSE README.md
}

install_pd_tool subfinder
install_pd_tool httpx
install_pd_tool katana

# gau (lc): padrão underscore + tar.gz, repo próprio
echo -e "${CYAN}[+] Instalando gau...${NC}"
GAU_VERSION=$(latest_version "lc/gau")
wget -q --show-progress \
  "https://github.com/lc/gau/releases/download/v${GAU_VERSION}/gau_${GAU_VERSION}_linux_amd64.tar.gz" \
  -O gau.tar.gz
tar -xzf gau.tar.gz
chmod +x gau
rm -f gau.tar.gz LICENSE README.md

install_tnn_tool assetfinder
install_tnn_tool waybackurls

echo ""
echo "[+] Ajustando PATH..."

if [ -f "$HOME/.zshrc" ]; then
  if ! grep -q "recon-toolkit/bin" "$HOME/.zshrc"; then
    echo 'export PATH=$PATH:$HOME/recon-toolkit/bin' >> "$HOME/.zshrc"
  fi
fi

if [ -f "$HOME/.bashrc" ]; then
  if ! grep -q "recon-toolkit/bin" "$HOME/.bashrc"; then
    echo 'export PATH=$PATH:$HOME/recon-toolkit/bin' >> "$HOME/.bashrc"
  fi
fi

echo ""
echo -e "${GREEN}╔════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║${NC}   recon-toolkit instalado  ${GREEN}✓${NC}            ${GREEN}║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════╝${NC}"
echo ""
echo -e "  ${GREEN}✓${NC} subfinder"
echo -e "  ${GREEN}✓${NC} assetfinder"
echo -e "  ${GREEN}✓${NC} httpx"
echo -e "  ${GREEN}✓${NC} katana"
echo -e "  ${GREEN}✓${NC} gau"
echo -e "  ${GREEN}✓${NC} waybackurls"
echo ""
echo -e "${CYAN}Local:${NC} $INSTALL_DIR"
echo ""
echo "Rode: source ~/.zshrc"
