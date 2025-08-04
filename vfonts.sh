#!/data/data/com.termux/files/usr/bin/bash

# ==============================================
# Termux Vfonts Changer Script
# 
# Description: A terminal-based font changer for Termux
# Features: Font preview, backup/restore, and stylish UI
# ==============================================

# Font directory paths
FONT_DIR="$(pwd)/fonts"          # Directory containing all available fonts
TERMUX_FONT="$HOME/.termux/font.ttf"              # Termux's current active font location
BACKUP_FONT="$HOME/.termux/font.ttf.bak"          # Backup of original font

# ==============================================
# COLOR DEFINITIONS
# (Using ANSI escape codes for terminal colors)
# ==============================================
BLACK='\033[0;30m'       # Standard black
RED='\033[1;38;5;196m'    # Bright red
GREEN='\033[1;38;5;46m'   # Bright green
YELLOW='\033[1;38;5;226m' # Bright yellow
BLUE='\033[1;38;5;33m'    # Bright blue
PURPLE='\033[1;38;5;93m'  # Purple
CYAN='\033[1;38;5;51m'    # Bright cyan
WHITE='\033[1;38;5;255m'  # Bright white
ORANGE='\033[1;38;5;202m' # Orange
PINK='\033[1;38;5;201m'   # Pink
NC='\033[0m'              # No Color (reset)

# ==============================================
# FUNCTION: show_banner
# Displays the main header/logo of the script
# ==============================================
show_banner() {
    clear
    echo -e "${PURPLE}"
    echo -e " ██▒   █▓  █████▒ ▒█████   ███▄    █ ▄▄▄█████▓  ██████"
    echo -e "▓██░   █▒▓██   ▒ ▒██▒  ██▒ ██ ▀█   █ ▓  ██▒ ▓▒▒██    ▒"
    echo -e " ▓██  █▒░▒████ ░ ▒██░  ██▒▓██  ▀█ ██▒▒ ▓██░ ▒░░ ▓██▄"  
    echo -e "  ▒██ █░░░▓█▒  ░ ▒██   ██░▓██▒  ▐▌██▒░ ▓██▓ ░   ▒   ██▒"
    echo -e "   ▒▀█░  ░▒█░    ░ ████▓▒░▒██░   ▓██░  ▒██▒ ░ ▒██████▒▒"
    echo -e "   ░ ▐░   ▒ ░    ░ ▒░▒░▒░ ░ ▒░   ▒ ▒   ▒ ░░   ▒ ▒▓▒ ▒ ░"
    echo -e "   ░ ░░   ░        ░ ▒ ▒░ ░ ░░   ░ ▒░    ░    ░ ░▒  ░ ░"
    echo -e "     ░░   ░ ░    ░ ░ ░ ▒     ░   ░ ░   ░      ░  ░  ░"
    echo -e "      ░              ░ ░           ░                ░"
    echo -e "     ░${NC}"
    echo -e "${BLUE}╔════════════════════════════════════════════════╗"
    echo -e "║${CYAN}             T E R M U X   V F O N T S          ${BLUE}║"
    echo -e "╚════════════════════════════════════════════════╝${NC}"
    echo -e "${YELLOW}› ${GREEN}A premium font changer for Termux terminal"
    echo -e "${YELLOW}› ${PURPLE}Font Directory: ${CYAN}$FONT_DIR${NC}\n"
}

# ==============================================
# FUNCTION: create_backup
# Creates backup of original font if none exists
# ==============================================
create_backup() {
    if [ ! -f "$BACKUP_FONT" ] && [ -f "$TERMUX_FONT" ]; then
        cp "$TERMUX_FONT" "$BACKUP_FONT"
        echo -e "${GREEN}✓ ${YELLOW}Created backup of original font${NC}"
        sleep 1
    fi
}

# ==============================================
# FUNCTION: spinner
# Shows a loading spinner for 3 seconds
# Usage: Called before applying any font changes
# ==============================================
spinner() {
    local pid=$!
    local delay=0.1
    local spinstr='|/-\'
    local end=$((SECONDS+3))  # Set 3-second duration
    
    while [ $SECONDS -lt $end ]; do
        local temp=${spinstr#?}
        printf " [%c] " "$spinstr"
        local spinstr=$temp${spinstr%"$temp"}
        sleep $delay
        printf "\b\b\b\b\b"
    done
    printf "    \b\b\b\b"
}

# ==============================================
# FUNCTION: show_menu
# Displays the main interactive menu
# ==============================================
show_menu() {
    echo -e "${BLUE}╔══════════════════════════════╗"
    echo -e "║${CYAN}      M A I N   M E N U       ${BLUE}║"
    echo -e "╠══════════════════════════════╣"
    echo -e "║${GREEN}1. ${YELLOW}Browse and Apply Fonts     ${BLUE}║"
    echo -e "║${GREEN}2. ${YELLOW}Reset to Default Font      ${BLUE}║"
    echo -e "║${GREEN}3. ${YELLOW}Restore Original Backup    ${BLUE}║"
    echo -e "║${RED}4. ${YELLOW}Exit                       ${BLUE}║"
    echo -e "╚══════════════════════════════╝${NC}"
    echo -ne "${PINK}›› ${YELLOW}Select option [1-4]: ${NC}"
}

# ==============================================
# FUNCTION: show_fonts
# Displays available fonts in a numbered list
# ==============================================
show_fonts() {
    fonts=($FONT_DIR/*.ttf)
    if [ ${#fonts[@]} -eq 0 ]; then
        echo -e "\n${RED}✗ ${YELLOW}No fonts found in $FONT_DIR${NC}"
        return 1
    fi
    
    echo -e "\n${BLUE}╔══════════════════════════════╗"
    echo -e "║${CYAN} A V A I L A B L E  F O N T S ${BLUE}║"
    echo -e "╠══════════════════════════════╣${NC}"
    
    for i in "${!fonts[@]}"; do
        echo -e "${BLUE}║${GREEN}$(($i+1)). ${YELLOW}$(basename "${fonts[$i]}")${NC}"
    done
    
    echo -e "${BLUE}╠══════════════════════════════╣"
    echo -e "║${PURPLE}0. ${YELLOW}Return to Main Menu        ${BLUE}║"
    echo -e "╚══════════════════════════════╝${NC}"
    echo -ne "${PINK}›› ${YELLOW}Enter font number to apply: ${NC}"
}

# ==============================================
# MAIN SCRIPT EXECUTION
# ==============================================

# Initialize - show banner and create backup
show_banner
create_backup

# Main program loop
while true; do
    show_menu
    read option

    case $option in
        1)  # Browse and apply fonts
            while true; do
                show_fonts
                read num
                
                if [[ "$num" =~ ^[0-9]+$ ]]; then
                    if [ "$num" -eq 0 ]; then
                        break  # Return to main menu
                    elif [ "$num" -le ${#fonts[@]} ] && [ "$num" -gt 0 ]; then
                        echo -ne "\n${GREEN}✓ ${YELLOW}Preparing to apply font..."
                        spinner  # Show 3-second spinner
                        (cp "${fonts[$(($num-1))]}" "$TERMUX_FONT" && termux-reload-settings) &>/dev/null
                        echo -e "\r${GREEN}✓ ${YELLOW}Applied: ${CYAN}$(basename "${fonts[$(($num-1))]}")${NC}"
                        sleep 1
                        break
                    else
                        echo -e "${RED}✗ ${YELLOW}Invalid number, try again${NC}"
                    fi
                else
                    echo -e "${RED}✗ ${YELLOW}Numbers only please${NC}"
                fi
            done
            ;;
            
        2)  # Reset to default font
            echo -ne "\n${GREEN}✓ ${YELLOW}Preparing to reset font..."
            spinner  # Show 3-second spinner
            ([ -f "$TERMUX_FONT" ] && rm "$TERMUX_FONT" && termux-reload-settings) &>/dev/null
            echo -e "\r${GREEN}✓ ${YELLOW}Default font restored${NC}"
            sleep 1
            ;;
            
        3)  # Restore from backup
            if [ -f "$BACKUP_FONT" ]; then
                echo -ne "\n${GREEN}✓ ${YELLOW}Preparing to restore backup..."
                spinner  # Show 3-second spinner
                (cp "$BACKUP_FONT" "$TERMUX_FONT" && termux-reload-settings) &>/dev/null
                echo -e "\r${GREEN}✓ ${YELLOW}Original font restored${NC}"
                sleep 1
            else
                echo -e "\n${RED}✗ ${YELLOW}No backup found${NC}"
                sleep 1
            fi
            ;;
            
        4)  # Exit script
            echo -e "\n${BLUE}╔════════════════════════════════════╗"
            echo -e "║${CYAN}  T H A N K S   F O R   U S I N G   ${BLUE}║"
            echo -e "╚════════════════════════════════════╝${NC}"
            echo -e "${PINK}›› ${YELLOW}Exiting Vfonts Changer...${NC}\n"
            exit 0
            ;;
            
        *)  # Invalid option
            echo -e "\n${RED}✗ ${YELLOW}Invalid option${NC}"
            sleep 1
            ;;
    esac
done
