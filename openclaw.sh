#!/bin/bash
# openclaw 설치/업데이트/제거 스크립트
# 사용법: bash openclaw.sh

set -euo pipefail

COMPOSE_FILE="${COMPOSE_FILE:-./docker-compose.yml}"
GATEWAY_CONTAINER="openclaw-gateway"
BACKUP_DIR="${HOME}/.openclaw-backups"

# 오류 발생 시 안내 메시지
trap 'echo ""; echo "❌ 오류가 발생했습니다. 위의 메시지를 확인하세요." >&2' ERR

# ───────────────────────────────────────────
# 사전 요구사항 체크
# ───────────────────────────────────────────
check_prereqs() {
  echo "🔍 사전 요구사항 확인 중..."

  # Docker 설치 및 실행 확인
  if ! command -v docker &>/dev/null; then
    echo "❌ Docker가 설치되어 있지 않습니다. https://docs.docker.com/get-docker/ 를 참고하세요."
    exit 1
  fi

  if ! docker info &>/dev/null; then
    echo "❌ Docker 데몬이 실행 중이지 않습니다. Docker를 시작한 후 다시 시도하세요."
    exit 1
  fi

  # Docker Compose v2 확인
  if ! docker compose version &>/dev/null; then
    echo "❌ Docker Compose v2가 필요합니다. Docker Desktop 또는 compose 플러그인을 설치하세요."
    exit 1
  fi

  # 디스크 여유 공간 확인 (최소 3GB)
  AVAILABLE_KB=$(df -k . | awk 'NR==2 {print $4}')
  REQUIRED_KB=$((3 * 1024 * 1024))  # 3GB in KB
  if [ "${AVAILABLE_KB}" -lt "${REQUIRED_KB}" ]; then
    AVAILABLE_GB=$(( AVAILABLE_KB / 1024 / 1024 ))
    echo "❌ 디스크 여유 공간이 부족합니다. 최소 3GB 필요 (현재: 약 ${AVAILABLE_GB}GB)"
    exit 1
  fi

  echo "   ✅ Docker: OK"
  echo "   ✅ Docker Compose v2: OK"
  echo "   ✅ 디스크 여유 공간: OK"
  echo ""
}

# ───────────────────────────────────────────
# 포트 충돌 감지
# ───────────────────────────────────────────
check_ports() {
  echo "🔍 포트 사용 여부 확인 중..."

  local PORTS=("${OPENCLAW_GATEWAY_PORT:-18789}" "${OPENCLAW_BRIDGE_PORT:-18790}")

  for PORT in "${PORTS[@]}"; do
    if ss -tlnp 2>/dev/null | grep -q ":${PORT} " || \
       lsof -iTCP:"${PORT}" -sTCP:LISTEN &>/dev/null 2>&1; then
      echo "❌ 포트 ${PORT}가 이미 사용 중입니다. .env에서 포트를 변경하거나 충돌 프로세스를 종료하세요."
      exit 1
    fi
  done

  echo "   ✅ 포트 18789, 18790: 사용 가능"
  echo ""
}

# ───────────────────────────────────────────
# healthcheck 폴링 (최대 60초)
# ───────────────────────────────────────────
wait_for_healthy() {
  echo "⏳ gateway 기동 대기 중 (최대 60초)..."
  local ELAPSED=0
  local INTERVAL=5

  while [ "${ELAPSED}" -lt 60 ]; do
    STATUS=$(docker inspect --format='{{.State.Health.Status}}' "${GATEWAY_CONTAINER}" 2>/dev/null || echo "unknown")
    if [ "${STATUS}" = "healthy" ]; then
      echo "   ✅ gateway가 정상 기동되었습니다."
      echo ""
      return 0
    fi
    sleep "${INTERVAL}"
    ELAPSED=$(( ELAPSED + INTERVAL ))
    echo "   ... 대기 중 (${ELAPSED}s / 상태: ${STATUS})"
  done

  echo "⚠️  60초 내에 healthy 상태가 되지 않았습니다. 로그를 확인하세요: docker compose logs openclaw-gateway"
  echo ""
}

# ───────────────────────────────────────────
# Chromium 설치
# ───────────────────────────────────────────
install_chromium() {
  echo "📦 Chromium 설치 중..."
  docker exec -u root "${GATEWAY_CONTAINER}" bash -c "
    apt-get update -qq && \
    apt-get install -y --no-install-recommends chromium \
    && echo '   ✅ Chromium 설치 완료'
  " 2>&1 || echo "⚠️  Chromium 설치 실패 (나중에 수동 설치 가능)"
  echo ""
}

# ───────────────────────────────────────────
# 설정 디렉토리 백업
# ───────────────────────────────────────────
backup_config() {
  local CONFIG_DIR="$1"
  if [ ! -d "${CONFIG_DIR}" ]; then
    return 0
  fi

  mkdir -p "${BACKUP_DIR}"
  local TIMESTAMP
  TIMESTAMP=$(date +%Y%m%d-%H%M%S)
  local BACKUP_FILE="${BACKUP_DIR}/openclaw-${TIMESTAMP}.tar.gz"

  echo "💾 설정 디렉토리 백업 중..."
  tar -czf "${BACKUP_FILE}" -C "$(dirname "${CONFIG_DIR}")" "$(basename "${CONFIG_DIR}")" 2>/dev/null || true
  echo "   ✅ 백업 완료: ${BACKUP_FILE}"
  echo ""
}

# ───────────────────────────────────────────
# 메뉴 선택
# ───────────────────────────────────────────
echo "==============================="
echo "   openclaw 설치/업데이트 스크립트"
echo "==============================="
echo ""
echo "  1) install    - 최초 설치"
echo "  2) update     - 업데이트"
echo "  3) uninstall  - 제거"
echo ""
read -rp "선택 (1/2/3): " CHOICE

case "$CHOICE" in
  1) MODE="install" ;;
  2) MODE="update" ;;
  3) MODE="uninstall" ;;
  *)
    echo "❌ 잘못된 선택입니다. 1, 2 또는 3을 입력하세요."
    exit 1
    ;;
esac

echo ""
echo "🚀 [$MODE] 모드로 실행합니다..."
echo ""

# ───────────────────────────────────────────
# .env 로드 (install/update)
# ───────────────────────────────────────────
if [ "$MODE" = "install" ] || [ "$MODE" = "update" ]; then
  if [ ! -f ".env" ]; then
    echo "❌ .env 파일이 없습니다."
    if [ -f ".env.example" ]; then
      echo "   .env.example을 복사 후 값을 채워주세요:"
      echo "   cp .env.example .env && nano .env"
    fi
    exit 1
  fi
  # shellcheck disable=SC1091
  source .env
fi

CONFIG_DIR="${OPENCLAW_CONFIG_DIR:-/home/ubuntu/.openclaw}"
WORKSPACE_DIR="${OPENCLAW_WORKSPACE_DIR:-$CONFIG_DIR/workspace}"

# ───────────────────────────────────────────
# install
# ───────────────────────────────────────────
if [ "$MODE" = "install" ]; then

  check_prereqs
  check_ports

  echo "📁 [1/4] 디렉토리 초기화..."
  mkdir -p "$CONFIG_DIR/agents/main/agent"
  mkdir -p "$CONFIG_DIR/browsers"
  mkdir -p "$WORKSPACE_DIR"
  chown -R 1000:1000 "$CONFIG_DIR"
  echo "   ✅ $CONFIG_DIR 디렉토리 준비 완료"
  echo ""

  echo "🐳 [2/4] 최신 이미지 pull..."
  docker compose -f "$COMPOSE_FILE" pull

  echo "⬆️  [3/4] 컨테이너 시작..."
  docker compose -f "$COMPOSE_FILE" up -d

  wait_for_healthy

  echo "📦 [4/4] Chromium 설치..."
  install_chromium

  echo ""
  echo "✅ openclaw [install] 완료!"
  echo "📋 로그 확인: docker compose logs -f"
  echo ""

  # openclaw-menu.sh 실행
  if [ -f "./openclaw-menu.sh" ]; then
    bash ./openclaw-menu.sh
  else
    echo "⚠️  openclaw-menu.sh 파일을 찾을 수 없습니다."
  fi

fi

# ───────────────────────────────────────────
# update
# ───────────────────────────────────────────
if [ "$MODE" = "update" ]; then

  backup_config "$CONFIG_DIR"

  echo "🐳 [1/4] 최신 이미지 pull..."
  docker compose -f "$COMPOSE_FILE" pull

  echo "⬇️  [2/4] 컨테이너 중지..."
  docker compose -f "$COMPOSE_FILE" down

  echo "⬆️  [3/4] 컨테이너 시작..."
  docker compose -f "$COMPOSE_FILE" up -d

  wait_for_healthy

  echo "📦 [4/4] Chromium 설치..."
  install_chromium

  echo ""
  echo "✅ openclaw [update] 완료!"
  echo "📋 로그 확인: docker compose logs -f"

fi

# ───────────────────────────────────────────
# uninstall
# ───────────────────────────────────────────
if [ "$MODE" = "uninstall" ]; then

  echo "⚠️  다음 작업이 수행됩니다:"
  echo "   - Docker 컨테이너 및 이미지 제거"
  echo "   - 설정 디렉토리 삭제: ${CONFIG_DIR}"
  echo ""
  read -rp "계속하시겠습니까? (yes/no): " CONFIRM

  if [ "$CONFIRM" != "yes" ]; then
    echo "제거를 취소했습니다."
    exit 0
  fi

  backup_config "$CONFIG_DIR"

  echo "⬇️  [1/3] 컨테이너 중지 및 제거..."
  docker compose -f "$COMPOSE_FILE" down --rmi all --volumes 2>/dev/null || true

  echo "🗑️  [2/3] 설정 디렉토리 제거..."
  if [ -d "$CONFIG_DIR" ]; then
    rm -rf "$CONFIG_DIR"
    echo "   ✅ $CONFIG_DIR 삭제 완료"
  fi

  echo "🧹 [3/3] 정리 완료"
  echo ""
  echo "✅ openclaw [uninstall] 완료!"
  echo "   백업 위치: ${BACKUP_DIR}"

fi
