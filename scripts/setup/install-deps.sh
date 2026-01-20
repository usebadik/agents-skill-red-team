#!/usr/bin/env bash
# Script: Install Dependencies
# Role: Setup
# Description: Install tools not included in Kali Linux by default

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
check_root() {
    if [[ $EUID -ne 0 ]]; then
        log_error "This script must be run as root"
        exit 1
    fi
}

# Update package lists
update_system() {
    log_info "Updating package lists..."
    apt-get update -qq
}

# Install Go (required for some tools)
install_go() {
    if command -v go &> /dev/null; then
        log_info "Go already installed: $(go version)"
        return
    fi
    
    log_info "Installing Go..."
    apt-get install -y golang-go
}

# Install subfinder
install_subfinder() {
    if command -v subfinder &> /dev/null; then
        log_info "subfinder already installed"
        return
    fi
    
    log_info "Installing subfinder..."
    go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
    
    # Add to PATH if not already
    if ! grep -q "go/bin" ~/.bashrc; then
        echo 'export PATH=$PATH:~/go/bin' >> ~/.bashrc
    fi
}

# Install amass
install_amass() {
    if command -v amass &> /dev/null; then
        log_info "amass already installed"
        return
    fi
    
    log_info "Installing amass..."
    go install -v github.com/owasp-amass/amass/v4/...@master
}

# Install chisel
install_chisel() {
    if command -v chisel &> /dev/null; then
        log_info "chisel already installed"
        return
    fi
    
    log_info "Installing chisel..."
    go install github.com/jpillora/chisel@latest
}

# Install BloodHound
install_bloodhound() {
    if dpkg -l | grep -q bloodhound; then
        log_info "BloodHound already installed"
        return
    fi
    
    log_info "Installing BloodHound..."
    apt-get install -y bloodhound
}

# Install SecLists and jq
install_extras() {
    log_info "Installing SecLists and jq..."
    apt-get install -y seclists jq

# Update CrackMapExec
install_crackmapexec() {
    log_info "Installing/Updating CrackMapExec..."
    apt-get install -y crackmapexec || pip3 install crackmapexec
}

# Install Impacket (latest)
install_impacket() {
    log_info "Installing/Updating Impacket..."
    pip3 install --upgrade impacket
}

# Install linPEAS/winPEAS
install_peas() {
    log_info "Downloading linPEAS and winPEAS..."
    
    mkdir -p /opt/peas
    cd /opt/peas
    
    # linPEAS
    if [ ! -f linpeas.sh ]; then
        wget -q https://github.com/carlospolop/PEASS-ng/releases/latest/download/linpeas.sh
        chmod +x linpeas.sh
    fi
    
    # winPEAS
    if [ ! -f winPEASx64.exe ]; then
        wget -q https://github.com/carlospolop/PEASS-ng/releases/latest/download/winPEASx64.exe
    fi
    
    log_info "PEAS tools installed in /opt/peas"
}

# Install dnscat2
install_dnscat2() {
    if [ -d /opt/dnscat2 ]; then
        log_info "dnscat2 already installed"
        return
    fi
    
    log_info "Installing dnscat2..."
    git clone https://github.com/iagox86/dnscat2.git /opt/dnscat2
    cd /opt/dnscat2/server
    gem install bundler
    bundle install
}

# Install evil-winrm
install_evil_winrm() {
    if command -v evil-winrm &> /dev/null; then
        log_info "evil-winrm already installed"
        return
    fi
    
    log_info "Installing evil-winrm..."
    gem install evil-winrm
}

# Verify installations
verify_tools() {
    log_info "Verifying tool installations..."
    
    tools=(
        "nmap"
        "masscan"
        "metasploit"
        "hydra"
        "sqlmap"
        "subfinder"
        "amass"
        "chisel"
        "crackmapexec"
        "evil-winrm"
    )
    
    for tool in "${tools[@]}"; do
        if command -v "$tool" &> /dev/null; then
            echo -e "  ✓ $tool"
        else
            echo -e "  ✗ $tool ${YELLOW}(not found)${NC}"
        fi
    done
}

# Main installation
main() {
    log_info "Starting dependency installation for Red Team Agent Skills..."
    
    check_root
    update_system
    
    install_go
    install_subfinder
    install_amass
    install_chisel
    install_bloodhound
    install_extras
    install_crackmapexec
    install_impacket
    install_peas
    install_dnscat2
    install_evil_winrm
    
    log_info "Installation complete!"
    verify_tools
    
    log_info "Please run 'source ~/.bashrc' to update your PATH"
}

main "$@"
