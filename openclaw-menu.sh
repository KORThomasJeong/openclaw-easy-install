#!/bin/bash

# OpenClaw CLI Interactive Menu Script
# Docker Compose 환경에서 openclaw-cli를 편리하게 사용하기 위한 대화형 메뉴

set -e

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color
BOLD='\033[1m'
DIM='\033[2m'

# Docker Compose 명령어 기본값
DOCKER_COMPOSE_CMD="docker compose run --rm openclaw-cli"

# 제목 출력 함수
print_header() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║                                                                ║"
    echo "║           🦞 OpenClaw CLI Interactive Menu 🦞                  ║"
    echo "║                                                                ║"
    echo "║          Your Personal AI Assistant Command Center             ║"
    echo "║                                                                ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# 섹션 헤더 출력
print_section_header() {
    echo -e "${MAGENTA}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# 명령 실행 헤더
print_command_header() {
    echo ""
    echo -e "${YELLOW}${BOLD}⚡ Executing Command...${NC}"
    echo -e "${DIM}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# 메인 메뉴
show_main_menu() {
    print_header
    echo -e "${BOLD}${BLUE}📋 MAIN MENU${NC}"
    echo ""
    echo -e "  ${GREEN}1)${NC}  🚀 초기 설정 및 구성       ${DIM}(Setup & Configuration)${NC}"
    echo -e "  ${GREEN}2)${NC}  🔍 상태 및 진단            ${DIM}(Status & Diagnostics)${NC}"
    echo -e "  ${GREEN}3)${NC}  🌐 Gateway 관리            ${DIM}(Gateway Management)${NC}"
    echo -e "  ${GREEN}4)${NC}  💬 채널 관리               ${DIM}(Channel Management)${NC}"
    echo -e "  ${GREEN}5)${NC}  🤖 AI 모델 관리            ${DIM}(Model Management)${NC}"
    echo -e "  ${GREEN}6)${NC}  🧠 메모리 관리             ${DIM}(Memory Management)${NC}"
    echo -e "  ${GREEN}7)${NC}  📨 메시지 & 채팅           ${DIM}(Messages & Chat)${NC}"
    echo -e "  ${GREEN}8)${NC}  🔌 플러그인 & 스킬         ${DIM}(Plugins & Skills)${NC}"
    echo -e "  ${GREEN}9)${NC}  🌐 브라우저 자동화         ${DIM}(Browser Automation)${NC}"
    echo -e "  ${GREEN}10)${NC} 🤝 에이전트 관리           ${DIM}(Agent Management)${NC}"
    echo -e "  ${GREEN}11)${NC} 🖥️  노드 & 디바이스         ${DIM}(Nodes & Devices)${NC}"
    echo -e "  ${GREEN}12)${NC} ⏰ 크론 & 스케줄           ${DIM}(Cron & Scheduling)${NC}"
    echo -e "  ${GREEN}13)${NC} ⚙️  시스템 고급 기능        ${DIM}(Advanced System)${NC}"
    echo ""
    print_section_header
    echo -e "  ${RED}${BOLD}0)${NC} ${RED}❌ 종료 (Exit)${NC}"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택하세요: "
}

# 1. 초기 설정 및 구성
menu_setup_info() {
    print_header
    echo -e "${BOLD}${BLUE}🚀 1. 초기 설정 및 구성 (Setup & Configuration)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 초기 설정 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  🎯 초기 설정 마법사           ${DIM}openclaw onboard${NC}"
    echo -e "  ${GREEN}2)${NC}  🛠️  빠른 설정                 ${DIM}openclaw onboard --flow quickstart${NC}"
    echo -e "  ${GREEN}3)${NC}  📝 수동 설정                  ${DIM}openclaw onboard --flow manual${NC}"
    echo -e "  ${GREEN}4)${NC}  ⚙️  설정 구성                 ${DIM}openclaw configure${NC}"
    echo -e "  ${GREEN}5)${NC}  🔄 설정 초기화                ${DIM}openclaw reset${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 정보 & UI ]${NC}"
    echo -e "  ${GREEN}6)${NC}  ℹ️  버전 정보                 ${DIM}openclaw --version${NC}"
    echo -e "  ${GREEN}7)${NC}  ❓ 도움말                     ${DIM}openclaw --help${NC}"
    echo -e "  ${GREEN}8)${NC}  🖥️  터미널 UI                 ${DIM}openclaw tui${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 서비스 관리 ]${NC}"
    echo -e "  ${GREEN}9)${NC}  🔄 서비스 재시작              ${DIM}openclaw gateway restart${NC}"
    echo -e "  ${GREEN}10)${NC} 🛑 서비스 중지                ${DIM}openclaw gateway stop${NC}"
    echo -e "  ${GREEN}11)${NC} ⬆️  업데이트                   ${DIM}openclaw update${NC}"
    echo -e "  ${GREEN}12)${NC} 🗑️  제거                       ${DIM}openclaw uninstall${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD onboard ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD onboard --flow quickstart ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD onboard --flow manual ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD configure ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD reset ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD --version ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD --help ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD tui ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD gateway restart ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD gateway stop ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD update ;;
        12) print_command_header; $DOCKER_COMPOSE_CMD uninstall ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_setup_info ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_setup_info
    fi
}

# 2. 상태 및 진단
menu_status_diagnosis() {
    print_header
    echo -e "${BOLD}${BLUE}🔍 2. 상태 및 진단 (Status & Diagnostics)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 상태 확인 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📊 전체 상태                  ${DIM}openclaw status${NC}"
    echo -e "  ${GREEN}2)${NC}  🔎 상세 상태                  ${DIM}openclaw status --deep${NC}"
    echo -e "  ${GREEN}3)${NC}  💚 헬스 체크                  ${DIM}openclaw health${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 진단 & 복구 ]${NC}"
    echo -e "  ${GREEN}4)${NC}  🩺 시스템 진단                ${DIM}openclaw doctor${NC}"
    echo -e "  ${GREEN}5)${NC}  🔧 자동 복구                  ${DIM}openclaw doctor --fix${NC}"
    echo -e "  ${GREEN}6)${NC}  🔬 상세 진단                  ${DIM}openclaw doctor --deep${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 보안 ]${NC}"
    echo -e "  ${GREEN}7)${NC}  🔒 보안 감사                  ${DIM}openclaw security audit${NC}"
    echo -e "  ${GREEN}8)${NC}  🛡️  보안 감사 & 수정           ${DIM}openclaw security audit --fix${NC}"
    echo -e "  ${GREEN}9)${NC}  🔐 상세 보안 감사             ${DIM}openclaw security audit --deep${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 로그 ]${NC}"
    echo -e "  ${GREEN}10)${NC} 📄 로그 보기                  ${DIM}openclaw logs${NC}"
    echo -e "  ${GREEN}11)${NC} 📜 실시간 로그                ${DIM}openclaw logs --follow${NC}"
    echo -e "  ${GREEN}12)${NC} 🌐 Gateway 로그               ${DIM}openclaw gateway logs${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD status ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD status --deep ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD health ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD doctor ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD doctor --fix ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD doctor --deep ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD security audit ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD security audit --fix ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD security audit --deep ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD logs ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD logs --follow ;;
        12) print_command_header; $DOCKER_COMPOSE_CMD gateway logs ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_status_diagnosis ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_status_diagnosis
    fi
}

# 3. Gateway 관리
menu_gateway() {
    print_header
    echo -e "${BOLD}${BLUE}🌐 3. Gateway 관리 (Gateway Management)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 상태 & 정보 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📊 Gateway 상태               ${DIM}openclaw gateway status${NC}"
    echo -e "  ${GREEN}2)${NC}  💚 Gateway 헬스               ${DIM}openclaw gateway health${NC}"
    echo -e "  ${GREEN}3)${NC}  🔍 Gateway 탐색               ${DIM}openclaw gateway probe${NC}"
    echo -e "  ${GREEN}4)${NC}  🔎 Gateway 발견               ${DIM}openclaw gateway discover${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 설치 & 관리 ]${NC}"
    echo -e "  ${GREEN}5)${NC}  📥 Gateway 설치               ${DIM}openclaw gateway install${NC}"
    echo -e "  ${GREEN}6)${NC}  🗑️  Gateway 제거               ${DIM}openclaw gateway uninstall${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 실행 제어 ]${NC}"
    echo -e "  ${GREEN}7)${NC}  ▶️  Gateway 시작               ${DIM}openclaw gateway start${NC}"
    echo -e "  ${GREEN}8)${NC}  ⏸️  Gateway 중지               ${DIM}openclaw gateway stop${NC}"
    echo -e "  ${GREEN}9)${NC}  🔄 Gateway 재시작             ${DIM}openclaw gateway restart${NC}"
    echo -e "  ${GREEN}10)${NC} 🚀 Gateway 직접 실행          ${DIM}openclaw gateway run${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 네트워크 & 호출 ]${NC}"
    echo -e "  ${GREEN}11)${NC} 📞 Gateway 호출               ${DIM}openclaw gateway call${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD gateway status ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD gateway health ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD gateway probe ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD gateway discover ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD gateway install ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD gateway uninstall ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD gateway start ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD gateway stop ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD gateway restart ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD gateway run ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD gateway call ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_gateway ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_gateway
    fi
}

# 4. 채널 관리
menu_channels() {
    print_header
    echo -e "${BOLD}${BLUE}💬 4. 채널 관리 (Channel Management)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 채널 정보 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📋 채널 목록                  ${DIM}openclaw channels list${NC}"
    echo -e "  ${GREEN}2)${NC}  📊 채널 상태                  ${DIM}openclaw channels status${NC}"
    echo -e "  ${GREEN}3)${NC}  📄 채널 로그                  ${DIM}openclaw channels logs${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 채널 관리 ]${NC}"
    echo -e "  ${GREEN}4)${NC}  ➕ 채널 추가                  ${DIM}openclaw channels add${NC}"
    echo -e "  ${GREEN}5)${NC}  ➖ 채널 제거                  ${DIM}openclaw channels remove${NC}"
    echo -e "  ${GREEN}6)${NC}  🔐 채널 로그인                ${DIM}openclaw channels login${NC}"
    echo -e "  ${GREEN}7)${NC}  🚪 채널 로그아웃              ${DIM}openclaw channels logout${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD channels list ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD channels status ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD channels logs ;;
        4)
            echo ""
            echo -e "${CYAN}채널 추가 설정:${NC}"
            echo -n "채널 타입 (telegram/slack/discord): "
            read channel_type
            echo -n "토큰: "
            read -s token
            echo ""
            print_command_header
            $DOCKER_COMPOSE_CMD channels add --channel "$channel_type" --token "$token"
            ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD channels remove ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD channels login ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD channels logout ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_channels ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_channels
    fi
}

# 5. AI 모델 관리
menu_models() {
    print_header
    echo -e "${BOLD}${BLUE}🤖 5. AI 모델 관리 (Model Management)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 모델 정보 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📋 모델 목록                  ${DIM}openclaw models list${NC}"
    echo -e "  ${GREEN}2)${NC}  📊 모델 상태                  ${DIM}openclaw models status${NC}"
    echo -e "  ${GREEN}3)${NC}  🔍 모델 스캔                  ${DIM}openclaw models scan${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 모델 설정 ]${NC}"
    echo -e "  ${GREEN}4)${NC}  ⚙️  모델 설정                 ${DIM}openclaw models set${NC}"
    echo -e "  ${GREEN}5)${NC}  🖼️  이미지 모델 설정          ${DIM}openclaw models set-image${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 별칭 관리 ]${NC}"
    echo -e "  ${GREEN}6)${NC}  📝 별칭 목록                  ${DIM}openclaw models aliases list${NC}"
    echo -e "  ${GREEN}7)${NC}  ➕ 별칭 추가                  ${DIM}openclaw models aliases add${NC}"
    echo -e "  ${GREEN}8)${NC}  ➖ 별칭 제거                  ${DIM}openclaw models aliases remove${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 대체 모델 (Fallback) ]${NC}"
    echo -e "  ${GREEN}9)${NC}  📋 대체 모델 목록             ${DIM}openclaw models fallbacks list${NC}"
    echo -e "  ${GREEN}10)${NC} ➕ 대체 모델 추가             ${DIM}openclaw models fallbacks add${NC}"
    echo -e "  ${GREEN}11)${NC} ➖ 대체 모델 제거             ${DIM}openclaw models fallbacks remove${NC}"
    echo -e "  ${GREEN}12)${NC} 🗑️  대체 모델 초기화          ${DIM}openclaw models fallbacks clear${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 이미지 대체 모델 ]${NC}"
    echo -e "  ${GREEN}13)${NC} 📋 이미지 대체 모델 목록      ${DIM}openclaw models image-fallbacks list${NC}"
    echo -e "  ${GREEN}14)${NC} ➕ 이미지 대체 모델 추가      ${DIM}openclaw models image-fallbacks add${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD models list ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD models status ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD models scan ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD models set ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD models set-image ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD models aliases list ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD models aliases add ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD models aliases remove ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD models fallbacks list ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD models fallbacks add ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD models fallbacks remove ;;
        12) print_command_header; $DOCKER_COMPOSE_CMD models fallbacks clear ;;
        13) print_command_header; $DOCKER_COMPOSE_CMD models image-fallbacks list ;;
        14) print_command_header; $DOCKER_COMPOSE_CMD models image-fallbacks add ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_models ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_models
    fi
}

# 6. 메모리 관리
menu_memory() {
    print_header
    echo -e "${BOLD}${BLUE}🧠 6. 메모리 관리 (Memory Management)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 메모리 작업 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📊 메모리 상태                ${DIM}openclaw memory status${NC}"
    echo -e "  ${GREEN}2)${NC}  🔄 메모리 인덱싱              ${DIM}openclaw memory index${NC}"
    echo -e "  ${GREEN}3)${NC}  🔍 메모리 검색                ${DIM}openclaw memory search${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD memory status ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD memory index ;;
        3)
            echo ""
            echo -e "${CYAN}메모리 검색:${NC}"
            echo -n "검색 쿼리: "
            read query
            print_command_header
            $DOCKER_COMPOSE_CMD memory search "$query"
            ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_memory ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_memory
    fi
}

# 7. 메시지 & 채팅 관리
menu_messages() {
    print_header
    echo -e "${BOLD}${BLUE}📨 7. 메시지 & 채팅 관리 (Messages & Chat)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 메시지 작업 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📤 메시지 전송                ${DIM}openclaw message send${NC}"
    echo -e "  ${GREEN}2)${NC}  📥 메시지 폴링                ${DIM}openclaw message poll${NC}"
    echo -e "  ${GREEN}3)${NC}  📖 메시지 읽기                ${DIM}openclaw message read${NC}"
    echo -e "  ${GREEN}4)${NC}  ✏️  메시지 편집                ${DIM}openclaw message edit${NC}"
    echo -e "  ${GREEN}5)${NC}  🗑️  메시지 삭제                ${DIM}openclaw message delete${NC}"
    echo -e "  ${GREEN}6)${NC}  🔍 메시지 검색                ${DIM}openclaw message search${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 반응 & 핀 ]${NC}"
    echo -e "  ${GREEN}7)${NC}  😊 반응 추가                  ${DIM}openclaw message react${NC}"
    echo -e "  ${GREEN}8)${NC}  📊 반응 목록                  ${DIM}openclaw message reactions${NC}"
    echo -e "  ${GREEN}9)${NC}  📌 메시지 고정                ${DIM}openclaw message pin${NC}"
    echo -e "  ${GREEN}10)${NC} 📍 메시지 고정 해제           ${DIM}openclaw message unpin${NC}"
    echo -e "  ${GREEN}11)${NC} 📋 고정된 메시지              ${DIM}openclaw message pins${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 권한 & 관리 ]${NC}"
    echo -e "  ${GREEN}12)${NC} 🔒 메시지 권한                ${DIM}openclaw message permissions${NC}"
    echo -e "  ${GREEN}13)${NC} ⏱️  타임아웃                   ${DIM}openclaw message timeout${NC}"
    echo -e "  ${GREEN}14)${NC} 👢 킥                         ${DIM}openclaw message kick${NC}"
    echo -e "  ${GREEN}15)${NC} 🚫 밴                         ${DIM}openclaw message ban${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD message send ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD message poll ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD message read ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD message edit ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD message delete ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD message search ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD message react ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD message reactions ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD message pin ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD message unpin ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD message pins ;;
        12) print_command_header; $DOCKER_COMPOSE_CMD message permissions ;;
        13) print_command_header; $DOCKER_COMPOSE_CMD message timeout ;;
        14) print_command_header; $DOCKER_COMPOSE_CMD message kick ;;
        15) print_command_header; $DOCKER_COMPOSE_CMD message ban ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_messages ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_messages
    fi
}

# 8. 플러그인 & 스킬 관리
menu_plugins() {
    print_header
    echo -e "${BOLD}${BLUE}🔌 8. 플러그인 & 스킬 관리 (Plugins & Skills)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 플러그인 관리 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📋 플러그인 목록              ${DIM}openclaw plugins list${NC}"
    echo -e "  ${GREEN}2)${NC}  ℹ️  플러그인 정보              ${DIM}openclaw plugins info${NC}"
    echo -e "  ${GREEN}3)${NC}  📥 플러그인 설치              ${DIM}openclaw plugins install${NC}"
    echo -e "  ${GREEN}4)${NC}  ✅ 플러그인 활성화            ${DIM}openclaw plugins enable${NC}"
    echo -e "  ${GREEN}5)${NC}  ❌ 플러그인 비활성화          ${DIM}openclaw plugins disable${NC}"
    echo -e "  ${GREEN}6)${NC}  🩺 플러그인 진단              ${DIM}openclaw plugins doctor${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 스킬 관리 ]${NC}"
    echo -e "  ${GREEN}7)${NC}  📋 스킬 목록                  ${DIM}openclaw skills list${NC}"
    echo -e "  ${GREEN}8)${NC}  ℹ️  스킬 정보                  ${DIM}openclaw skills info${NC}"
    echo -e "  ${GREEN}9)${NC}  ✔️  스킬 체크                  ${DIM}openclaw skills check${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD plugins list ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD plugins info ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD plugins install ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD plugins enable ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD plugins disable ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD plugins doctor ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD skills list ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD skills info ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD skills check ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_plugins ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_plugins
    fi
}

# 9. 브라우저 자동화
menu_browser() {
    print_header
    echo -e "${BOLD}${BLUE}🌐 9. 브라우저 자동화 (Browser Automation)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 브라우저 제어 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📊 브라우저 상태              ${DIM}openclaw browser status${NC}"
    echo -e "  ${GREEN}2)${NC}  ▶️  브라우저 시작              ${DIM}openclaw browser start${NC}"
    echo -e "  ${GREEN}3)${NC}  ⏹️  브라우저 중지              ${DIM}openclaw browser stop${NC}"
    echo -e "  ${GREEN}4)${NC}  🔄 프로필 초기화              ${DIM}openclaw browser reset-profile${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 탭 관리 ]${NC}"
    echo -e "  ${GREEN}5)${NC}  ➕ 탭 열기                    ${DIM}openclaw tabs open${NC}"
    echo -e "  ${GREEN}6)${NC}  🎯 탭 포커스                  ${DIM}openclaw tabs focus${NC}"
    echo -e "  ${GREEN}7)${NC}  ❌ 탭 닫기                    ${DIM}openclaw tabs close${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 프로필 관리 ]${NC}"
    echo -e "  ${GREEN}8)${NC}  ➕ 프로필 생성                ${DIM}openclaw profiles create-profile${NC}"
    echo -e "  ${GREEN}9)${NC}  🗑️  프로필 삭제                ${DIM}openclaw profiles delete-profile${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 페이지 작업 ]${NC}"
    echo -e "  ${GREEN}10)${NC} 🧭 페이지 이동                ${DIM}openclaw navigate${NC}"
    echo -e "  ${GREEN}11)${NC} 📸 스크린샷                   ${DIM}openclaw screenshot${NC}"
    echo -e "  ${GREEN}12)${NC} 📄 스냅샷                     ${DIM}openclaw snapshot${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD browser status ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD browser start ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD browser stop ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD browser reset-profile ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD tabs open ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD tabs focus ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD tabs close ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD profiles create-profile ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD profiles delete-profile ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD navigate ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD screenshot ;;
        12) print_command_header; $DOCKER_COMPOSE_CMD snapshot ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_browser ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_browser
    fi
}

# 10. 에이전트 관리
menu_agents() {
    print_header
    echo -e "${BOLD}${BLUE}🤝 10. 에이전트 관리 (Agent Management)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 에이전트 작업 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📋 에이전트 목록              ${DIM}openclaw agents list${NC}"
    echo -e "  ${GREEN}2)${NC}  ➕ 에이전트 추가              ${DIM}openclaw agents add${NC}"
    echo -e "  ${GREEN}3)${NC}  🗑️  에이전트 삭제              ${DIM}openclaw agents delete${NC}"
    echo -e "  ${GREEN}4)${NC}  🚀 에이전트 실행              ${DIM}openclaw agent${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD agents list ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD agents add ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD agents delete ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD agent ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_agents ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_agents
    fi
}

# 11. 노드 & 디바이스 관리
menu_nodes() {
    print_header
    echo -e "${BOLD}${BLUE}🖥️  11. 노드 & 디바이스 관리 (Nodes & Devices)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 노드 정보 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📋 노드 목록                  ${DIM}openclaw nodes${NC}"
    echo -e "  ${GREEN}2)${NC}  🌐 디바이스 목록              ${DIM}openclaw devices${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 노드 관리 ]${NC}"
    echo -e "  ${GREEN}3)${NC}  📊 노드 상태                  ${DIM}openclaw node status${NC}"
    echo -e "  ${GREEN}4)${NC}  🚀 노드 실행                  ${DIM}openclaw node run${NC}"
    echo -e "  ${GREEN}5)${NC}  📥 노드 설치                  ${DIM}openclaw node install${NC}"
    echo -e "  ${GREEN}6)${NC}  🗑️  노드 제거                  ${DIM}openclaw node uninstall${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 노드 제어 ]${NC}"
    echo -e "  ${GREEN}7)${NC}  ▶️  노드 시작                  ${DIM}openclaw node start${NC}"
    echo -e "  ${GREEN}8)${NC}  ⏹️  노드 중지                  ${DIM}openclaw node stop${NC}"
    echo -e "  ${GREEN}9)${NC}  🔄 노드 재시작                ${DIM}openclaw node restart${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD nodes ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD devices ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD node status ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD node run ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD node install ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD node uninstall ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD node start ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD node stop ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD node restart ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_nodes ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_nodes
    fi
}

# 12. 크론 & 스케줄 관리
menu_cron() {
    print_header
    echo -e "${BOLD}${BLUE}⏰ 12. 크론 & 스케줄 관리 (Cron & Scheduling)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 크론 정보 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📊 크론 상태                  ${DIM}openclaw cron status${NC}"
    echo -e "  ${GREEN}2)${NC}  📋 크론 작업 목록             ${DIM}openclaw cron list${NC}"
    echo -e "  ${GREEN}3)${NC}  📜 크론 실행 기록             ${DIM}openclaw cron runs${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 크론 관리 ]${NC}"
    echo -e "  ${GREEN}4)${NC}  ➕ 크론 작업 추가             ${DIM}openclaw cron add${NC}"
    echo -e "  ${GREEN}5)${NC}  ✏️  크론 작업 편집             ${DIM}openclaw cron edit${NC}"
    echo -e "  ${GREEN}6)${NC}  🗑️  크론 작업 제거             ${DIM}openclaw cron rm${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 크론 제어 ]${NC}"
    echo -e "  ${GREEN}7)${NC}  ✅ 크론 작업 활성화           ${DIM}openclaw cron enable${NC}"
    echo -e "  ${GREEN}8)${NC}  ❌ 크론 작업 비활성화         ${DIM}openclaw cron disable${NC}"
    echo -e "  ${GREEN}9)${NC}  ▶️  크론 작업 실행             ${DIM}openclaw cron run${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD cron status ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD cron list ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD cron runs ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD cron add ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD cron edit ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD cron rm ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD cron enable ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD cron disable ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD cron run ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_cron ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_cron
    fi
}

# 13. 시스템 고급 기능
menu_advanced() {
    print_header
    echo -e "${BOLD}${BLUE}⚙️  13. 시스템 고급 기능 (Advanced System)${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 시스템 모니터링 ]${NC}"
    echo -e "  ${GREEN}1)${NC}  📊 시스템 이벤트              ${DIM}openclaw system event${NC}"
    echo -e "  ${GREEN}2)${NC}  💓 마지막 하트비트            ${DIM}openclaw system heartbeat last${NC}"
    echo -e "  ${GREEN}3)${NC}  ✅ 하트비트 활성화            ${DIM}openclaw system heartbeat enable${NC}"
    echo -e "  ${GREEN}4)${NC}  ❌ 하트비트 비활성화          ${DIM}openclaw system heartbeat disable${NC}"
    echo -e "  ${GREEN}5)${NC}  👤 프레즌스 상태              ${DIM}openclaw presence${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 설정 관리 ]${NC}"
    echo -e "  ${GREEN}6)${NC}  📖 설정 조회                  ${DIM}openclaw config get${NC}"
    echo -e "  ${GREEN}7)${NC}  ✏️  설정 변경                  ${DIM}openclaw config set${NC}"
    echo -e "  ${GREEN}8)${NC}  🗑️  설정 삭제                  ${DIM}openclaw config unset${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 인증 & 보안 ]${NC}"
    echo -e "  ${GREEN}9)${NC}  🔐 인증 추가                  ${DIM}openclaw auth add${NC}"
    echo -e "  ${GREEN}10)${NC} 🔑 토큰 설정                  ${DIM}openclaw auth setup-token${NC}"
    echo -e "  ${GREEN}11)${NC} 📋 토큰 붙여넣기              ${DIM}openclaw auth paste-token${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ 승인 & 허용 ]${NC}"
    echo -e "  ${GREEN}12)${NC} ✅ 승인 조회                  ${DIM}openclaw approvals get${NC}"
    echo -e "  ${GREEN}13)${NC} ⚙️  승인 설정                  ${DIM}openclaw approvals set${NC}"
    echo -e "  ${GREEN}14)${NC} ➕ 허용 목록 추가             ${DIM}openclaw allowlist add${NC}"
    echo -e "  ${GREEN}15)${NC} ➖ 허용 목록 제거             ${DIM}openclaw allowlist remove${NC}"
    echo ""
    echo -e "  ${CYAN}${BOLD}[ ACP & 기타 ]${NC}"
    echo -e "  ${GREEN}16)${NC} 📊 ACP 상태                   ${DIM}openclaw acp status${NC}"
    echo -e "  ${GREEN}17)${NC} 💚 ACP 헬스                   ${DIM}openclaw acp health${NC}"
    echo -e "  ${GREEN}18)${NC} 📋 ACP 세션                   ${DIM}openclaw acp sessions${NC}"
    echo -e "  ${GREEN}19)${NC} 🔍 스캔                       ${DIM}openclaw scan${NC}"
    echo -e "  ${GREEN}20)${NC} 📦 샌드박스 목록              ${DIM}openclaw sandbox list${NC}"
    echo ""
    print_section_header
    echo -e "  ${YELLOW}0)${NC} ⬅️  뒤로 가기"
    echo ""
    echo -e -n "${YELLOW}➜${NC} 선택: "

    read choice
    case $choice in
        1) print_command_header; $DOCKER_COMPOSE_CMD system event ;;
        2) print_command_header; $DOCKER_COMPOSE_CMD system heartbeat last ;;
        3) print_command_header; $DOCKER_COMPOSE_CMD system heartbeat enable ;;
        4) print_command_header; $DOCKER_COMPOSE_CMD system heartbeat disable ;;
        5) print_command_header; $DOCKER_COMPOSE_CMD presence ;;
        6) print_command_header; $DOCKER_COMPOSE_CMD config get ;;
        7) print_command_header; $DOCKER_COMPOSE_CMD config set ;;
        8) print_command_header; $DOCKER_COMPOSE_CMD config unset ;;
        9) print_command_header; $DOCKER_COMPOSE_CMD auth add ;;
        10) print_command_header; $DOCKER_COMPOSE_CMD auth setup-token ;;
        11) print_command_header; $DOCKER_COMPOSE_CMD auth paste-token ;;
        12) print_command_header; $DOCKER_COMPOSE_CMD approvals get ;;
        13) print_command_header; $DOCKER_COMPOSE_CMD approvals set ;;
        14) print_command_header; $DOCKER_COMPOSE_CMD allowlist add ;;
        15) print_command_header; $DOCKER_COMPOSE_CMD allowlist remove ;;
        16) print_command_header; $DOCKER_COMPOSE_CMD acp status ;;
        17) print_command_header; $DOCKER_COMPOSE_CMD acp health ;;
        18) print_command_header; $DOCKER_COMPOSE_CMD acp sessions ;;
        19) print_command_header; $DOCKER_COMPOSE_CMD scan ;;
        20) print_command_header; $DOCKER_COMPOSE_CMD sandbox list ;;
        0) return ;;
        *) echo -e "${RED}❌ 잘못된 선택입니다.${NC}"; sleep 1; menu_advanced ;;
    esac

    if [ "$choice" != "0" ]; then
        echo ""
        echo -e "${GREEN}${BOLD}✅ 명령이 완료되었습니다!${NC}"
        echo -e -n "${DIM}Press Enter to continue...${NC}"
        read
        menu_advanced
    fi
}

# 메인 루프
main() {
    while true; do
        show_main_menu
        read main_choice

        case $main_choice in
            1) menu_setup_info ;;
            2) menu_status_diagnosis ;;
            3) menu_gateway ;;
            4) menu_channels ;;
            5) menu_models ;;
            6) menu_memory ;;
            7) menu_messages ;;
            8) menu_plugins ;;
            9) menu_browser ;;
            10) menu_agents ;;
            11) menu_nodes ;;
            12) menu_cron ;;
            13) menu_advanced ;;
            0)
                clear
                echo -e "${CYAN}${BOLD}"
                echo "╔════════════════════════════════════════════════════════════════╗"
                echo "║                                                                ║"
                echo "║              Thank you for using OpenClaw CLI!                ║"
                echo "║                                                                ║"
                echo "║                  🦞 Happy Automating! 🦞                       ║"
                echo "║                                                                ║"
                echo "╚════════════════════════════════════════════════════════════════╝"
                echo -e "${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ 잘못된 선택입니다. 다시 시도해주세요.${NC}"
                sleep 1
                ;;
        esac
    done
}

# 스크립트 실행
main
