# Recon-Toolkit

Script de automação que instala e configura localmente um conjunto de ferramentas de reconhecimento usadas na fase de recon de pentests web e bug bounty.


## Ferramentas instaladas

- **Subfinder** (ProjectDiscovery): enumeração passiva de subdomínios
- **Assetfinder** (tomnomnom): descoberta de domínios e subdomínios relacionados via fontes públicas
- **Httpx** (ProjectDiscovery): probe HTTP em massa, identifica hosts vivos, status code, título e tecnologias
- **Katana** (ProjectDiscovery): crawler para descoberta de endpoints
- **Gau** (lc): coleta URLs conhecidas de fontes passivas (Wayback Machine, Common Crawl, OTX, urlscan.io)
- **Waybackurls** (tomnomnom): coleta URLs arquivadas no Wayback Machine

Cada ferramenta é baixada na versão mais recente disponível no GitHub no momento da execução, não em versões fixas no script.

## Uso

```bash
chmod +x recon-toolkit.sh
./recon-toolkit.sh
source ~/.zshrc
```

Não precisa de `sudo`. As ferramentas ficam em `~/recon-toolkit/bin` e disponíveis no PATH do usuário.

## Demonstração

<img width="2560" height="1147" alt="image" src="https://github.com/user-attachments/assets/3e2f3f29-81c1-4af1-8c9d-6e3063690da6" />


## Fluxo de recon sugerido

```bash
subfinder -d alvo.com -silent > subs.txt
assetfinder --subs-only alvo.com >> subs.txt
sort -u subs.txt -o subs.txt

cat subs.txt | httpx -silent -o live.txt

cat live.txt | katana -silent > urls.txt
cat live.txt | gau >> urls.txt
cat live.txt | waybackurls >> urls.txt
sort -u urls.txt -o urls.txt
```
