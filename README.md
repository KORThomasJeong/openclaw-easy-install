# OpenClaw Easy Install

Docker를 이용해 **OpenClaw**를 쉽게 설치·관리하는 스크립트 모음입니다.

---

## 프로젝트 소개

[OpenClaw](https://openclaw.ai)는 Claude AI를 기반으로 한 개인 AI 어시스턴트 플랫폼으로, Telegram·Slack·Discord 등 다양한 채널과 연동하여 대화형 자동화를 제공합니다.

이 저장소는 OpenClaw를 Docker Compose 환경에서 운영하기 위한 설치·업데이트·관리 스크립트를 제공합니다.

---

## 시스템 요구사항

| 항목 | 최소 요구사항 |
|------|-------------|
| OS | Linux (Ubuntu 20.04+) / macOS |
| Docker | 24.0+ |
| Docker Compose | v2 (plugin) |
| 디스크 여유 공간 | 3GB 이상 |
| 메모리 | 2GB 이상 권장 |

---

## 빠른 시작

```bash
# 1. 저장소 클론
git clone https://github.com/KORThomasJeong/openclaw-easy-install.git
cd openclaw-easy-install

# 2. 환경 변수 설정
cp .env.example .env
nano .env   # OPENCLAW_GATEWAY_TOKEN 등 필수 값 입력

# 3. 설치 스크립트 실행
bash openclaw.sh
# → 메뉴에서 "1) install" 선택
```

---

## 환경변수 설명 (`.env`)

`.env.example`을 복사하여 `.env`를 만들고 아래 값을 채워주세요.

| 변수 | 기본값 | 설명 |
|------|--------|------|
| `OPENCLAW_CONFIG_DIR` | `/home/ubuntu/.openclaw` | 설정·에이전트·브라우저 데이터 저장 경로 |
| `OPENCLAW_WORKSPACE_DIR` | `~/.openclaw/workspace` | 워크스페이스 경로 |
| `OPENCLAW_GATEWAY_PORT` | `18789` | Gateway API 포트 |
| `OPENCLAW_BRIDGE_PORT` | `18790` | Bridge 포트 |
| `OPENCLAW_GATEWAY_BIND` | `loopback` | 바인딩 모드 (`loopback` / `lan`) |
| `OPENCLAW_GATEWAY_TOKEN` | *(필수)* | Gateway 인증 토큰 (`openssl rand -hex 32`으로 생성) |
| `CLAUDE_AI_SESSION_KEY` | *(선택)* | Claude AI 세션 키 |
| `CLAUDE_WEB_SESSION_KEY` | *(선택)* | Claude 웹 세션 키 |
| `CLAUDE_WEB_COOKIE` | *(선택)* | Claude 웹 쿠키 |
| `OPENCLAW_IMAGE` | `ghcr.io/openclaw/openclaw:latest` | 사용할 Docker 이미지 |
| `OPENCLAW_EXTRA_MOUNTS` | *(선택)* | 추가 볼륨 마운트 (쉼표 구분) |
| `OPENCLAW_HOME_VOLUME` | *(선택)* | named volume 또는 홈 경로 |
| `OPENCLAW_DOCKER_APT_PACKAGES` | *(선택)* | 컨테이너 내 추가 APT 패키지 |

---

## `openclaw.sh` - 설치/업데이트/제거

```bash
bash openclaw.sh
```

실행 후 다음 메뉴에서 선택합니다:

```
  1) install    - 최초 설치
  2) update     - 업데이트
  3) uninstall  - 제거
```

### 1) install (최초 설치)

수행 순서:
1. **사전 요구사항 체크** - Docker, Docker Compose v2, 디스크 공간(3GB) 확인
2. **포트 충돌 감지** - 18789, 18790 포트 사용 여부 확인
3. **디렉토리 초기화** - config, browsers, workspace 디렉토리 생성
4. **이미지 Pull** - 최신 Docker 이미지 다운로드
5. **컨테이너 시작** - Docker Compose up
6. **기동 대기** - healthcheck 폴링 (최대 60초)
7. **Chromium 설치** - 브라우저 자동화를 위한 Chromium 설치
8. **`openclaw-menu.sh` 실행** - 대화형 관리 메뉴로 진입

### 2) update (업데이트)

수행 순서:
1. **설정 백업** - `~/.openclaw-backups/openclaw-YYYYMMDD-HHMMSS.tar.gz` 생성
2. **이미지 Pull** - 최신 이미지 다운로드
3. **컨테이너 재시작** - down → up
4. **기동 대기** - healthcheck 폴링 (최대 60초)
5. **Chromium 재설치** - 업데이트 후 재설치

### 3) uninstall (제거)

수행 순서:
1. **설정 백업** - 삭제 전 자동 백업
2. **컨테이너 제거** - `docker compose down --rmi all`
3. **설정 디렉토리 삭제** - `OPENCLAW_CONFIG_DIR` 삭제

---

## `openclaw-menu.sh` - 대화형 관리 메뉴

설치 완료 후 자동으로 실행되거나, 언제든지 직접 실행 가능:

```bash
bash openclaw-menu.sh
```

13개 카테고리로 OpenClaw CLI 기능을 대화형으로 실행합니다:

| 번호 | 카테고리 | 주요 기능 |
|------|----------|-----------|
| 1 | 초기 설정 및 구성 | onboard, configure, reset, 버전 확인 |
| 2 | 상태 및 진단 | status, health, doctor, 보안 감사, 로그 |
| 3 | Gateway 관리 | 상태 확인, 시작/중지/재시작, discover |
| 4 | 채널 관리 | Telegram/Slack/Discord 채널 추가·제거·로그인 |
| 5 | AI 모델 관리 | 모델 목록·설정, 별칭, 대체 모델 관리 |
| 6 | 메모리 관리 | 메모리 상태, 인덱싱, 검색 |
| 7 | 메시지 & 채팅 | 메시지 전송·편집·삭제, 반응, 핀, 권한 |
| 8 | 플러그인 & 스킬 | 플러그인·스킬 설치·활성화·비활성화 |
| 9 | 브라우저 자동화 | 브라우저 시작/중지, 탭·프로필 관리, 스크린샷 |
| 10 | 에이전트 관리 | 에이전트 목록·추가·삭제·실행 |
| 11 | 노드 & 디바이스 | 노드·디바이스 목록, 노드 설치·제어 |
| 12 | 크론 & 스케줄 | 크론 작업 추가·편집·실행·비활성화 |
| 13 | 시스템 고급 기능 | 이벤트, 하트비트, 설정, 인증, ACP, 샌드박스 |

---

## `openclaw-manager.sh` - 디바이스 페어링 관리

디바이스 페어링을 전용으로 관리하는 스크립트입니다:

```bash
bash openclaw-manager.sh
```

| 메뉴 | 기능 |
|------|------|
| 1) Pair Device | 대시보드 토큰 추출 → 브라우저 접속 후 Pending 기기 승인/거부 |
| 2) Unpair Device | 연결된 기기 선택 해제 또는 전체 해제 (`clean`) |
| 3) Status | 연결된 기기 목록·역할·IP 확인 |
| 4) Telegram Pairing | Telegram 페어링 현황 조회 및 승인 |

---

## 설치 후 필수 설정

### tools.profile 설정 (중요!)

OpenClaw는 보안상의 이유로 신규 설치 시 `tools.profile`이 자동으로 **`messaging`(제한 모드)** 으로 설정됩니다. 이 모드에서는 파일·터미널 등의 도구가 비활성화되어 있습니다.

AI 어시스턴트로서 파일 접근, 터미널 실행 등 전체 기능을 사용하려면 설치 후 아래 명령을 실행하세요:

```bash
docker compose exec -T openclaw-gateway node dist/index.js config set tools.profile full
```

| profile 값 | 설명 |
|------------|------|
| `messaging` | 기본값. 메시지 채널 도구만 활성화 (파일·터미널 비활성) |
| `full` | 파일 접근, 터미널, 브라우저 자동화 등 모든 도구 활성화 |

> **참고**: 공식 문서에 따르면 보안상 새 설치는 `messaging` 모드가 기본값이며, 파일/터미널 도구는 의도적으로 수동 설정이 필요합니다.

---

## 업데이트 방법

```bash
bash openclaw.sh
# → "2) update" 선택
```

또는 수동으로:

```bash
docker compose pull
docker compose down && docker compose up -d
```

---

## 제거 방법

```bash
bash openclaw.sh
# → "3) uninstall" 선택
```

제거 전 설정 디렉토리가 자동으로 `~/.openclaw-backups/`에 백업됩니다.

---

## 문제 해결 가이드

### 컨테이너가 시작되지 않을 때

```bash
# 로그 확인
docker compose logs openclaw-gateway

# 컨테이너 상태 확인
docker ps -a
```

### 포트 충돌이 발생할 때

```bash
# 포트 사용 프로세스 확인
ss -tlnp | grep -E '18789|18790'

# .env에서 포트 변경
OPENCLAW_GATEWAY_PORT=18800
OPENCLAW_BRIDGE_PORT=18801
```

### healthcheck가 실패할 때

```bash
# healthcheck 상태 확인
docker inspect openclaw-gateway | grep -A 10 Health

# 수동으로 healthcheck 테스트
docker exec openclaw-gateway curl -sf http://localhost:18789/healthz
```

### Chromium 설치 실패 시

```bash
# 수동으로 Chromium 설치
docker exec -u root openclaw-gateway bash -c \
  "apt-get update && apt-get install -y --no-install-recommends chromium"
```

### 권한 오류가 발생할 때

```bash
# 설정 디렉토리 권한 수정
sudo chown -R 1000:1000 ~/.openclaw
```
