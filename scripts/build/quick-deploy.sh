#!/bin/bash

# Quick Deploy Script for Farmalite
# Interactive script for easy deployment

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

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

print_banner() {
    clear
    echo -e "${PURPLE}"
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║                   🚀 Farmalite Quick Deploy 🚀                 ║"
    echo "║                  Interactive Build & Upload Tool               ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

select_environment() {
    echo -e "${WHITE}Select target environment:${NC}"
    echo -e "${BLUE}1)${NC} Development (dev)"
    echo -e "${YELLOW}2)${NC} Staging (staging)"  
    echo -e "${RED}3)${NC} Production (production)"
    echo ""
    
    while true; do
        read -p "$(echo -e "${CYAN}Enter your choice (1-3): ${NC}")" choice
        case $choice in
            1)
                echo "dev"
                return 0
                ;;
            2)
                echo "staging"
                return 0
                ;;
            3)
                echo "production"
                return 0
                ;;
            *)
                echo -e "${RED}❌ Invalid choice. Please enter 1, 2, or 3.${NC}"
                ;;
        esac
    done
}

select_build_type() {
    echo ""
    echo -e "${WHITE}Select build type:${NC}"
    echo -e "${GREEN}1)${NC} Release (recommended)"
    echo -e "${BLUE}2)${NC} Debug"
    echo ""
    
    while true; do
        read -p "$(echo -e "${CYAN}Enter your choice (1-2) [default: 1]: ${NC}")" choice
        case $choice in
            1|"")
                echo "release"
                return 0
                ;;
            2)
                echo "debug"
                return 0
                ;;
            *)
                echo -e "${RED}❌ Invalid choice. Please enter 1 or 2.${NC}"
                ;;
        esac
    done
}

confirm_upload() {
    echo ""
    read -p "$(echo -e "${CYAN}Upload to Firebase App Distribution? (Y/n): ${NC}")" upload_choice
    case $upload_choice in
        n|N|no|No|NO)
            echo "false"
            ;;
        *)
            echo "true"
            ;;
    esac
}

confirm_increment() {
    echo ""
    read -p "$(echo -e "${CYAN}Auto-increment build number? (Y/n): ${NC}")" increment_choice
    case $increment_choice in
        n|N|no|No|NO)
            echo "false"
            ;;
        *)
            echo "true"
            ;;
    esac
}

show_summary() {
    local env=$1
    local build_type=$2
    local upload=$3
    local increment=$4
    
    echo ""
    echo -e "${WHITE}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${WHITE}║                        Build Summary                         ║${NC}"
    echo -e "${WHITE}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo -e "${BLUE}Environment:      ${WHITE}$env${NC}"
    echo -e "${BLUE}Build Type:       ${WHITE}$build_type${NC}"
    echo -e "${BLUE}Firebase Upload:  ${WHITE}$([ "$upload" = "true" ] && echo "Yes" || echo "No")${NC}"
    echo -e "${BLUE}Auto Increment:   ${WHITE}$([ "$increment" = "true" ] && echo "Yes" || echo "No")${NC}"
    echo ""
}

main() {
    print_banner
    
    # Interactive selections
    local environment=$(select_environment)
    local build_type=$(select_build_type)
    local upload=$(confirm_upload)
    local increment=$(confirm_increment)
    
    # Show summary
    show_summary "$environment" "$build_type" "$upload" "$increment"
    
    # Confirm before proceeding
    echo -e "${YELLOW}⚠️  This will start the build process with the above configuration.${NC}"
    read -p "$(echo -e "${CYAN}Continue? (Y/n): ${NC}")" confirm
    
    case $confirm in
        n|N|no|No|NO)
            echo -e "${YELLOW}🛑 Build cancelled by user.${NC}"
            exit 0
            ;;
    esac
    
    # Build deployment command
    local deploy_cmd="$SCRIPT_DIR/deploy.sh $environment"
    
    if [ "$build_type" = "debug" ]; then
        deploy_cmd="$deploy_cmd --debug"
    fi
    
    if [ "$upload" = "false" ]; then
        deploy_cmd="$deploy_cmd --no-firebase"
    fi
    
    if [ "$increment" = "false" ]; then
        deploy_cmd="$deploy_cmd --keep-build"
    fi
    
    # Execute deployment
    echo ""
    echo -e "${GREEN}🚀 Starting deployment...${NC}"
    echo -e "${BLUE}Command: $deploy_cmd${NC}"
    echo ""
    
    # Run the deployment script
    exec $deploy_cmd
}

# Check if bc is available (required for deploy script)
if ! command -v bc &> /dev/null; then
    echo -e "${RED}❌ Error: 'bc' calculator is required but not installed.${NC}"
    echo -e "${YELLOW}Please install it using:${NC}"
    echo -e "${WHITE}  macOS: brew install bc${NC}"
    echo -e "${WHITE}  Ubuntu/Debian: sudo apt-get install bc${NC}"
    exit 1
fi

# Run main function
main "$@"
