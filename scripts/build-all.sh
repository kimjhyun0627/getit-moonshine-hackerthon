#!/bin/bash

echo "🏗️ 모든 PIPY 서비스 빌드 시작..."
echo ""

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 에러 처리
set -e

# Frontend 빌드
echo -e "${BLUE}📦 프론트엔드 빌드...${NC}"
cd frontend
npm run build
echo -e "${GREEN}✅ 프론트엔드 빌드 완료${NC}"
cd ..

# Backend 빌드
echo -e "${BLUE}☕ 백엔드 빌드...${NC}"
cd backend
./gradlew build
echo -e "${GREEN}✅ 백엔드 빌드 완료${NC}"
cd ..

# AI 서비스는 Python이므로 별도 빌드 불필요
echo -e "${BLUE}🐍 AI 서비스 의존성 확인...${NC}"
cd ai
if command -v python3 &> /dev/null; then
    python3 -c "import fastapi, uvicorn; print('AI 서비스 의존성 확인 완료')"
elif command -v python &> /dev/null; then
    python -c "import fastapi, uvicorn; print('AI 서비스 의존성 확인 완료')"
fi
echo -e "${GREEN}✅ AI 서비스 확인 완료${NC}"
cd ..

echo ""
echo -e "${GREEN}🎉 모든 서비스 빌드 완료!${NC}"
echo ""
echo "빌드 결과:"
echo "  • 프론트엔드: frontend/dist/"
echo "  • 백엔드: backend/build/"
echo "  • AI 서비스: 의존성 확인 완료"
echo ""
