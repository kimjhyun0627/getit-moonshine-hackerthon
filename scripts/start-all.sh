#!/bin/bash

echo "🚀 모든 PIPY 서비스 시작 중..."
echo ""

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 프로세스 ID 저장 배열
pids=()

# 종료 시 모든 프로세스 정리
cleanup() {
    echo ""
    echo -e "${YELLOW}🛑 모든 서비스 종료 중...${NC}"
    for pid in "${pids[@]}"; do
        if kill -0 "$pid" 2>/dev/null; then
            kill "$pid"
        fi
    done
    wait
    echo -e "${GREEN}✅ 모든 서비스가 종료되었습니다.${NC}"
    exit 0
}

trap cleanup SIGINT SIGTERM

# AI 서비스 시작 (백그라운드)
echo -e "${BLUE}🤖 AI 서비스 시작... (포트 8000)${NC}"
cd ai
if command -v python3 &> /dev/null; then
    python3 main.py &
elif command -v python &> /dev/null; then
    python main.py &
else
    echo -e "${RED}❌ Python이 설치되지 않았습니다.${NC}"
    exit 1
fi
AI_PID=$!
pids+=($AI_PID)
cd ..

sleep 2

# 백엔드 시작 (백그라운드)
echo -e "${BLUE}☕ 백엔드 서비스 시작... (포트 3000)${NC}"
cd backend
./gradlew bootRun --args='--spring.profiles.active=local' &
BACKEND_PID=$!
pids+=($BACKEND_PID)
cd ..

sleep 3

# 프론트엔드 시작 (포그라운드)
echo -e "${BLUE}🖼️ 프론트엔드 서비스 시작... (포트 5173)${NC}"
echo ""
echo -e "${GREEN}🌟 서비스 URL:${NC}"
echo "  • 프론트엔드: http://localhost:5173"
echo "  • 백엔드 API: http://localhost:3000"
echo "  • AI 서비스: http://localhost:8000"
echo ""
echo -e "${YELLOW}💡 Ctrl+C를 눌러 모든 서비스를 종료할 수 있습니다.${NC}"
echo ""

cd frontend
npm run dev

# 프론트엔드가 종료되면 다른 서비스들도 종료
cleanup
