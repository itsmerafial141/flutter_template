#!/bin/bash

# Firebase Token Setup Helper
# Quick script to setup Firebase authentication token

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

# Get project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

print_banner() {
    echo -e "${PURPLE}"
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║            🔑 Firebase Token Setup Helper 🔑                   ║"
    echo "║        Setup authentication untuk build scripts                ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

show_menu() {
    echo -e "${WHITE}Pilih metode setup Firebase authentication:${NC}"
    echo ""
    echo -e "${BLUE}1)${NC} Generate dan simpan Firebase CI Token (Recommended)"
    echo -e "${BLUE}2)${NC} Input Firebase CI Token yang sudah ada"
    echo -e "${BLUE}3)${NC} Cek status authentication saat ini"
    echo -e "${BLUE}4)${NC} Hapus Firebase token yang tersimpan"
    echo -e "${BLUE}5)${NC} Lihat dokumentasi lengkap"
    echo -e "${RED}0)${NC} Keluar"
    echo ""
}

generate_and_save_token() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Metode 1: Generate Firebase CI Token${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${WHITE}Langkah-langkah:${NC}"
    echo -e "${BLUE}1. Browser akan terbuka untuk login ke Google${NC}"
    echo -e "${BLUE}2. Pilih akun Google yang memiliki akses ke project Firebase${NC}"
    echo -e "${BLUE}3. Token akan otomatis disimpan${NC}"
    echo ""

    read -p "$(echo -e "${CYAN}Lanjutkan generate token? (y/N): ${NC}")" confirm

    if [[ ! $confirm =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}⏭️  Dibatalkan${NC}"
        return
    fi

    echo ""
    echo -e "${CYAN}🔄 Generating Firebase CI token...${NC}"
    echo ""

    # Generate token and capture output
    TOKEN=$(firebase login:ci 2>&1 | grep -oE '1//[A-Za-z0-9_-]+' | head -1)

    if [ -z "$TOKEN" ]; then
        echo -e "${RED}❌ Gagal generate token${NC}"
        echo -e "${YELLOW}💡 Coba jalankan manual: firebase login:ci${NC}"
        return 1
    fi

    # Save to file
    echo "$TOKEN" > "$PROJECT_ROOT/.firebase-token"
    chmod 600 "$PROJECT_ROOT/.firebase-token"

    echo ""
    echo -e "${GREEN}✅ Token berhasil disimpan!${NC}"
    echo -e "${BLUE}📁 Location: $PROJECT_ROOT/.firebase-token${NC}"
    echo -e "${GREEN}🎉 Setup selesai! Build script akan otomatis menggunakan token ini.${NC}"
    echo ""
}

input_existing_token() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Metode 2: Input Token yang Sudah Ada${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${WHITE}Jika Anda sudah punya Firebase CI token dari:${NC}"
    echo -e "${BLUE}- Generate sebelumnya dengan: firebase login:ci${NC}"
    echo -e "${BLUE}- CI/CD environment variable${NC}"
    echo -e "${BLUE}- Shared dari team member${NC}"
    echo ""

    read -p "$(echo -e "${CYAN}Masukkan Firebase CI Token: ${NC}")" TOKEN

    if [ -z "$TOKEN" ]; then
        echo -e "${RED}❌ Token tidak boleh kosong${NC}"
        return 1
    fi

    # Basic validation
    if [[ ! $TOKEN =~ ^1//[A-Za-z0-9_-]+$ ]]; then
        echo -e "${YELLOW}⚠️  Format token tidak valid (harus dimulai dengan '1//')${NC}"
        read -p "$(echo -e "${CYAN}Tetap simpan? (y/N): ${NC}")" confirm
        if [[ ! $confirm =~ ^[Yy]$ ]]; then
            return 1
        fi
    fi

    # Save to file
    echo "$TOKEN" > "$PROJECT_ROOT/.firebase-token"
    chmod 600 "$PROJECT_ROOT/.firebase-token"

    echo ""
    echo -e "${GREEN}✅ Token berhasil disimpan!${NC}"
    echo -e "${BLUE}📁 Location: $PROJECT_ROOT/.firebase-token${NC}"
    echo ""

    # Test token
    echo -e "${CYAN}🔍 Testing token...${NC}"
    if firebase projects:list --token "$TOKEN" > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Token valid dan berfungsi!${NC}"
    else
        echo -e "${YELLOW}⚠️  Token mungkin tidak valid atau expired${NC}"
        echo -e "${YELLOW}💡 Coba generate ulang dengan opsi 1${NC}"
    fi
    echo ""
}

check_status() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Status Firebase Authentication${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""

    # Check file
    if [ -f "$PROJECT_ROOT/.firebase-token" ]; then
        TOKEN=$(cat "$PROJECT_ROOT/.firebase-token")
        echo -e "${GREEN}✅ File token ditemukan: .firebase-token${NC}"
        echo -e "${BLUE}   Preview: ${TOKEN:0:20}...${NC}"
        echo ""

        # Test token
        echo -e "${CYAN}🔍 Testing token validity...${NC}"
        if firebase projects:list --token "$TOKEN" > /dev/null 2>&1; then
            echo -e "${GREEN}✅ Token VALID dan dapat digunakan${NC}"
            echo ""
            echo -e "${WHITE}Firebase Projects yang dapat diakses:${NC}"
            firebase projects:list --token "$TOKEN" 2>/dev/null || true
        else
            echo -e "${RED}❌ Token TIDAK VALID atau expired${NC}"
            echo -e "${YELLOW}💡 Generate ulang dengan opsi 1${NC}"
        fi
    else
        echo -e "${YELLOW}⚠️  File token tidak ditemukan${NC}"
    fi

    echo ""

    # Check environment variable
    if [ -n "$FIREBASE_TOKEN" ]; then
        echo -e "${GREEN}✅ Environment variable FIREBASE_TOKEN terdeteksi${NC}"
        echo -e "${BLUE}   Preview: ${FIREBASE_TOKEN:0:20}...${NC}"
    else
        echo -e "${YELLOW}ℹ️  Environment variable FIREBASE_TOKEN tidak di-set${NC}"
    fi

    echo ""

    # Check Firebase CLI login
    echo -e "${CYAN}🔍 Checking Firebase CLI login status...${NC}"
    if firebase projects:list > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Firebase CLI sudah login${NC}"
        echo -e "${BLUE}   Current user:${NC}"
        firebase login:list 2>/dev/null || true
    else
        echo -e "${YELLOW}⚠️  Firebase CLI belum login${NC}"
        echo -e "${YELLOW}💡 Setup token dengan opsi 1 atau 2${NC}"
    fi

    echo ""
}

remove_token() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Hapus Firebase Token${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""

    if [ ! -f "$PROJECT_ROOT/.firebase-token" ]; then
        echo -e "${YELLOW}ℹ️  File token tidak ditemukan${NC}"
        return
    fi

    echo -e "${RED}⚠️  Ini akan menghapus file: .firebase-token${NC}"
    echo -e "${YELLOW}   Anda perlu setup ulang untuk menggunakan token lagi${NC}"
    echo ""

    read -p "$(echo -e "${CYAN}Lanjutkan hapus token? (y/N): ${NC}")" confirm

    if [[ $confirm =~ ^[Yy]$ ]]; then
        rm -f "$PROJECT_ROOT/.firebase-token"
        echo -e "${GREEN}✅ Token berhasil dihapus${NC}"
    else
        echo -e "${YELLOW}⏭️  Dibatalkan${NC}"
    fi
    echo ""
}

show_docs() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Dokumentasi Firebase Authentication${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${WHITE}📖 Lihat dokumentasi lengkap di:${NC}"
    echo -e "${BLUE}   $SCRIPT_DIR/FIREBASE_AUTH.md${NC}"
    echo ""
    echo -e "${WHITE}📝 Ringkasan cara penggunaan:${NC}"
    echo ""
    echo -e "${GREEN}1. File Token (Otomatis):${NC}"
    echo -e "${BLUE}   Script akan otomatis load dari .firebase-token${NC}"
    echo ""
    echo -e "${GREEN}2. Environment Variable:${NC}"
    echo -e "${BLUE}   export FIREBASE_TOKEN=\"1//your-token-here\"${NC}"
    echo -e "${BLUE}   ./scripts/build/deploy.sh dev${NC}"
    echo ""
    echo -e "${GREEN}3. Permanent Setup (di ~/.zshrc):${NC}"
    echo -e "${BLUE}   echo 'export FIREBASE_TOKEN=\"...\"' >> ~/.zshrc${NC}"
    echo ""

    read -p "$(echo -e "${CYAN}Buka dokumentasi lengkap? (y/N): ${NC}")" open_docs
    if [[ $open_docs =~ ^[Yy]$ ]]; then
        if command -v open &> /dev/null; then
            open "$SCRIPT_DIR/FIREBASE_AUTH.md"
        elif command -v xdg-open &> /dev/null; then
            xdg-open "$SCRIPT_DIR/FIREBASE_AUTH.md"
        else
            cat "$SCRIPT_DIR/FIREBASE_AUTH.md"
        fi
    fi
    echo ""
}

main() {
    print_banner

    # Check Firebase CLI
    if ! command -v firebase &> /dev/null; then
        echo -e "${RED}❌ Firebase CLI tidak terinstall${NC}"
        echo -e "${YELLOW}💡 Install dengan: npm install -g firebase-tools${NC}"
        exit 1
    fi

    while true; do
        show_menu
        read -p "$(echo -e "${CYAN}Pilih opsi (0-5): ${NC}")" choice
        echo ""

        case $choice in
            1)
                generate_and_save_token
                ;;
            2)
                input_existing_token
                ;;
            3)
                check_status
                ;;
            4)
                remove_token
                ;;
            5)
                show_docs
                ;;
            0)
                echo -e "${GREEN}👋 Selesai!${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Pilihan tidak valid${NC}"
                echo ""
                ;;
        esac

        read -p "$(echo -e "${CYAN}Tekan Enter untuk kembali ke menu...${NC}")"
        clear
        print_banner
    done
}

# Run main
main "$@"
