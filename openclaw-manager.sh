#!/bin/bash

BOLD='\033[1m'
DIM='\033[2m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'
DEFAULT_HOST="http://127.0.0.1:18789"

function show_header() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "  ╭─────────────────────────────────────────────────────────╮"
    echo "  │                                                         │"
    echo "  │    ◆  OpenClaw CLI Management System                    │"
    echo "  │                                                         │"
    printf "  │    Gateway  ›  %-40s │\n" "${DEFAULT_HOST}"
    echo "  │                                                         │"
    echo "  ╰─────────────────────────────────────────────────────────╯"
    echo -e "${NC}"
}

# 1. 페어링 하기
function action_pairing() {
    show_header
    echo -e "  ${BOLD}[ 새로운 기기 페어링 ]${NC}\n"
    echo -en "  ${DIM}도메인 입력 (엔터 시 ${DEFAULT_HOST}):${NC} "
    read USER_INPUT
    BASE_URL=${USER_INPUT:-$DEFAULT_HOST}

    echo -e "\n  ${YELLOW}▸${NC} 토큰 추출 중..."
    DASH_LOG=$(docker compose run --rm openclaw-cli dashboard --no-open 2>&1)
    TOKEN_PART=$(echo "$DASH_LOG" | grep -oE "#token=[a-zA-Z0-9]+")

    if [ -z "$TOKEN_PART" ]; then
        echo -e "\n  ${RED}✗ 토큰 추출 실패.${NC}"
        read -p "  엔터를 누르면 돌아갑니다."
        return
    fi

    [[ "${BASE_URL}" != */ ]] && BASE_URL="${BASE_URL}/"
    echo -e "\n  ${GREEN}✓ 접속 주소:${NC} ${BOLD}${BASE_URL}${TOKEN_PART}${NC}"
    echo -e "\n  ${DIM}브라우저 접속 후 엔터를 누르세요.${NC}"
    read

    RAW_LIST=$(docker compose exec -T openclaw-gateway node dist/index.js devices list 2>/dev/null)
    declare -A P_MAP
    I=0
    echo -e "\n  ${CYAN}${BOLD}[ Pending 기기 목록 ]${NC}"
    echo -e "  ${DIM}─────────────────────────────────────────${NC}"

    while read -r ID; do
        I=$((I+1))
        P_MAP[$I]=$ID
        echo -e "  ${GREEN}[$I]${NC} $ID"
    done < <(echo "$RAW_LIST" | grep -oE "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}")

    if [ $I -eq 0 ]; then
        echo -e "\n  ${DIM}대기 중인 기기가 없습니다.${NC}"
        sleep 1
        return
    fi

    echo -e "  ${DIM}─────────────────────────────────────────${NC}"
    echo -en "\n  ${DIM}승인: 번호 / 거부: r+번호${NC}\n  ${BOLD}›${NC} "
    read ACT

    if [[ "$ACT" == r* ]]; then
        docker compose exec -T openclaw-gateway node dist/index.js devices reject "${P_MAP[${ACT#r}]}"
        echo -e "\n  ${RED}✗ 거부 완료.${NC}"
    else
        docker compose exec -T openclaw-gateway node dist/index.js devices approve "${P_MAP[$ACT]}"
        echo -e "\n  ${GREEN}✓ 승인 완료.${NC}"
    fi
    sleep 1
}

# 2. Telegram 페어링 현황 보기
function action_telegram_status() {
    show_header
    echo -e "  ${BOLD}[ Telegram 페어링 현황 ]${NC}\n"
    echo -e "  ${YELLOW}▸${NC} 조회 중...\n"

    RAW=$(docker compose run --rm openclaw-cli pairing list telegram 2>/dev/null)

    I=0
    echo -e "  ${CYAN}${BOLD}[ 대기 중인 페어링 요청 ]${NC}"
    echo -e "  ${DIM}─────────────────────────────────────────────────────────${NC}"
    printf "  ${BOLD}%-10s %-14s %-24s %-20s${NC}\n" "Code" "Telegram ID" "이름" "요청 시각"
    echo -e "  ${DIM}─────────────────────────────────────────────────────────${NC}"

    while IFS='│' read -r _ col1 col2 col3 col4 _; do
        CODE=$(echo "$col1" | tr -d ' ')
        TID=$(echo "$col2" | tr -d ' ')
        META=$(echo "$col3" | tr -d ' ')
        TS=$(echo "$col4" | tr -d ' ')
        [[ "$CODE" =~ ^[A-Z0-9]{8}$ ]] || continue
        FIRST=$(echo "$META" | grep -oP '"firstName":"\K[^"]+')
        LAST=$(echo "$META" | grep -oP '"lastName":"\K[^"]+')
        DATE=$(echo "$TS" | sed 's/T/ /; s/\..*//')
        I=$((I+1))
        printf "  ${GREEN}%-10s${NC} %-14s %-24s ${DIM}%-20s${NC}\n" "$CODE" "$TID" "${FIRST} ${LAST}" "$DATE"
    done < <(echo "$RAW")

    if [ $I -eq 0 ]; then
        echo -e "  ${DIM}대기 중인 요청이 없습니다.${NC}"
    fi

    echo -e "  ${DIM}─────────────────────────────────────────────────────────${NC}"
    echo -e "\n  ${DIM}총 ${I}건${NC}"
    echo ""
    read -p "  엔터를 누르면 돌아갑니다."
}

# 2-2. Telegram 페어링 승인
function action_telegram_approve() {
    show_header
    echo -e "  ${BOLD}[ Telegram 페어링 승인 ]${NC}\n"
    echo -e "  ${YELLOW}▸${NC} 대기 중인 요청 조회 중...\n"

    RAW=$(docker compose run --rm openclaw-cli pairing list telegram 2>/dev/null)

    declare -A CODE_MAP
    declare -A USER_MAP
    declare -A NAME_MAP
    I=0

    echo -e "  ${CYAN}${BOLD}[ 대기 중인 Telegram 페어링 요청 ]${NC}"
    echo -e "  ${DIM}─────────────────────────────────────────${NC}"

    while IFS='│' read -r _ col1 col2 col3 col4 _; do
        CODE=$(echo "$col1" | tr -d ' ')
        TID=$(echo "$col2" | tr -d ' ')
        META=$(echo "$col3" | tr -d ' ')
        [[ "$CODE" =~ ^[A-Z0-9]{8}$ ]] || continue
        FIRST=$(echo "$META" | grep -oP '"firstName":"\K[^"]+')
        LAST=$(echo "$META" | grep -oP '"lastName":"\K[^"]+')
        I=$((I+1))
        CODE_MAP[$I]=$CODE
        USER_MAP[$I]=$TID
        NAME_MAP[$I]="${FIRST} ${LAST}"
        echo -e "  ${GREEN}[$I]${NC} ${BOLD}${FIRST} ${LAST}${NC}  ${DIM}(ID: ${TID} / Code: ${CODE})${NC}"
    done < <(echo "$RAW")

    if [ $I -eq 0 ]; then
        echo -e "\n  ${DIM}대기 중인 Telegram 페어링 요청이 없습니다.${NC}"
        read -p "  엔터를 누르면 돌아갑니다."
        return
    fi

    echo -e "  ${DIM}─────────────────────────────────────────${NC}"
    echo -e "  ${DIM}번호: 승인 | q: 취소${NC}"
    echo -en "  ${BOLD}›${NC} "
    read ACT

    if [[ "$ACT" == "q" ]]; then
        return
    elif [[ -n "${CODE_MAP[$ACT]}" ]]; then
        docker compose run --rm openclaw-cli pairing approve telegram "${CODE_MAP[$ACT]}" 2>/dev/null
        echo -e "\n  ${GREEN}✓ ${NAME_MAP[$ACT]} 승인 완료.${NC}"
    else
        echo -e "\n  ${RED}✗ 잘못된 입력입니다.${NC}"
    fi
    sleep 1
}

# 2-3. Telegram 서브메뉴
function action_telegram_menu() {
    while true; do
        show_header
        echo -e "  ${BOLD}[ Telegram 페어링 관리 ]${NC}"
        echo ""
        echo -e "  ${CYAN}${BOLD}1${NC}  현황 보기         ${DIM}pairing list telegram${NC}"
        echo -e "  ${GREEN}${BOLD}2${NC}  요청 승인         ${DIM}대기 중인 요청 승인${NC}"
        echo -e "  ${DIM}q  돌아가기${NC}"
        echo ""
        echo -e "  ${DIM}──────────────────────────────────────────${NC}"
        echo -en "  ${BOLD}›${NC} "
        read SUB
        case $SUB in
            1) action_telegram_status ;;
            2) action_telegram_approve ;;
            q|Q) return ;;
        esac
    done
}

# 3. 페어링 끊기
function action_manage() {
    show_header
    echo -e "  ${BOLD}[ 페어링 끊기 ]${NC}\n"

    RAW_LIST=$(docker compose exec -T openclaw-gateway node dist/index.js devices list 2>/dev/null)

    # 기기 ID는 Device 컬럼에 2줄로 나뉘어 표시됨 (35자 + 29자 = 64자)
    # Role 컬럼은 첫 번째 줄에만 값이 있음
    # Device:Role 쌍을 추출해 paste로 2줄씩 합침
    PAIRED_BLOCK=$(echo "$RAW_LIST" | sed -n '/Paired/,$p')
    DEVICE_ROWS=$(
        echo "$PAIRED_BLOCK" \
        | awk -F'│' 'NF>2 {
            dev=$2; role=$3;
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", dev);
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", role);
            if (dev ~ /^[0-9a-f]+$/) print dev ":" role
        }'
    )
    # paste - - 로 2줄씩 묶기: "part1:role\tpart2:"  → "fullid:role"
    CLEAN_PAIRS=$(
        echo "$DEVICE_ROWS" | paste - - | awk -F'\t' '{
            split($1, a, ":"); split($2, b, ":");
            print a[1] b[1] ":" a[2]
        }'
    )

    declare -A ID_MAP
    declare -A ROLE_MAP
    I=0
    echo -e "  ${CYAN}${BOLD}[ 연결된 기기 목록 ]${NC}"
    echo -e "  ${DIM}─────────────────────────────────────────${NC}"

    while IFS=: read -r ID ROLE; do
        if [ -n "$ID" ]; then
            I=$((I+1))
            ID_MAP[$I]=$ID
            ROLE_MAP[$I]=${ROLE:-operator}
            echo -e "  ${GREEN}[$I]${NC} ${ID:0:16}...${ID: -8}  ${DIM}(${ROLE:-operator})${NC}"
        fi
    done < <(echo "$CLEAN_PAIRS")

    if [ $I -eq 0 ]; then
        echo -e "\n  ${DIM}연결된 기기가 없습니다.${NC}"
        read -p "  엔터를 누르면 돌아갑니다."
        return
    fi

    echo -e "  ${DIM}─────────────────────────────────────────${NC}"
    echo -e "  ${DIM}번호: 해제 | clean: 전체삭제 | q: 취소${NC}"
    echo -en "  ${BOLD}›${NC} "
    read ACT

    if [[ "$ACT" == "clean" ]]; then
        docker compose exec -T openclaw-gateway node dist/index.js devices clear --yes
        echo -e "\n  ${GREEN}✓ 전체 해제 완료.${NC}"
    elif [[ "$ACT" != "q" && -n "${ID_MAP[$ACT]}" ]]; then
        docker compose exec -T openclaw-gateway node dist/index.js devices remove "${ID_MAP[$ACT]}"
        echo -e "\n  ${GREEN}✓ 해제 완료.${NC}"
    fi
    sleep 1
}

# 메인 루프
while true; do
    show_header
    echo -e "  ${BOLD}Select an action:${NC}"
    echo ""
    echo -e "  ${GREEN}${BOLD}1${NC}  Pair Device       ${DIM}새로운 기기 페어링${NC}"
    echo -e "  ${RED}${BOLD}2${NC}  Unpair Device     ${DIM}페어링 끊기${NC}"
    echo -e "  ${CYAN}${BOLD}3${NC}  Status            ${DIM}현재 상태 보기${NC}"
    echo -e "  ${YELLOW}${BOLD}4${NC}  Telegram Pairing  ${DIM}Telegram 페어링 승인${NC}"
    echo -e "  ${DIM}5  Exit              종료${NC}"
    echo ""
    echo -e "  ${DIM}──────────────────────────────────────────${NC}"
    echo -en "  ${BOLD}›${NC} "
    read MENU
    case $MENU in
        1) action_pairing ;;
        2) action_manage ;;
        3)
            show_header
            echo -e "  ${BOLD}[ 현재 기기 상태 ]${NC}\n"
            RAW=$(docker compose exec -T openclaw-gateway node dist/index.js devices list 2>/dev/null)

            # Paired 수 표시
            PAIRED_COUNT=$(echo "$RAW" | grep -oE 'Paired \([0-9]+\)')
            echo -e "  ${CYAN}${BOLD}${PAIRED_COUNT:-Paired (0)}${NC}"
            echo -e "  ${DIM}─────────────────────────────────────────────────────${NC}"
            printf "  ${BOLD}%-26s %-10s %-15s${NC}\n" "Device ID" "Role" "IP"
            echo -e "  ${DIM}─────────────────────────────────────────────────────${NC}"

            # Device(2), Roles(3), IP(6) 컬럼 추출 후 2줄씩 합쳐서 출력
            echo "$RAW" | sed -n '/Paired/,$p' \
            | awk -F'│' 'NF>2 {
                dev=$2; role=$3; ip=$6;
                gsub(/^[[:space:]]+|[[:space:]]+$/, "", dev);
                gsub(/^[[:space:]]+|[[:space:]]+$/, "", role);
                gsub(/^[[:space:]]+|[[:space:]]+$/, "", ip);
                if (dev ~ /^[0-9a-f]+$/) print dev ":" role ":" ip
            }' \
            | paste - - \
            | awk -F'\t' '{
                split($1, a, ":"); split($2, b, ":");
                id = a[1] b[1];
                role = (a[2] != "" ? a[2] : b[2]);
                ip   = (a[3] != "" ? a[3] : b[3]);
                short = substr(id,1,10) "..." substr(id,length(id)-7);
                printf "  %-26s %-10s %-15s\n", short, role, ip
            }'

            echo -e "  ${DIM}─────────────────────────────────────────────────────${NC}"
            echo ""
            read -p "  엔터를 누르면 돌아갑니다."
            ;;
        4) action_telegram_menu ;;
        5) clear; exit 0 ;;
    esac
done

//Script by Thomasjeong