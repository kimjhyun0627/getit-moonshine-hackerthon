#!/bin/bash

echo "🧹 모든 PIPY 서비스 정리 시작..."
echo ""

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Frontend 정리
echo -e "${BLUE}📦 프론트엔드 정리...${NC}"
cd frontend
if [ -d "node_modules" ]; then
    rm -rf node_modules
    echo "  • node_modules 삭제"
fi
if [ -d "dist" ]; then
    rm -rf dist
    echo "  • dist 삭제"
fi
if [ -d ".vite" ]; then
    rm -rf .vite
    echo "  • .vite 삭제"
fi
echo -e "${GREEN}✅ 프론트엔드 정리 완료${NC}"
cd ..

# Backend 정리
echo -e "${BLUE}☕ 백엔드 정리...${NC}"
cd backend
if [ -d "build" ]; then
    rm -rf build
    echo "  • build 삭제"
fi
if [ -d ".gradle" ]; then
    rm -rf .gradle
    echo "  • .gradle 삭제"
fi
if [ -d "out" ]; then
    rm -rf out
    echo "  • out 삭제"
fi
echo -e "${GREEN}✅ 백엔드 정리 완료${NC}"
cd ..

# AI 서비스 정리
echo -e "${BLUE}🐍 AI 서비스 정리...${NC}"
cd ai
if [ -d "__pycache__" ]; then
    rm -rf __pycache__
    echo "  • __pycache__ 삭제"
fi
if [ -d ".pytest_cache" ]; then
    rm -rf .pytest_cache
    echo "  • .pytest_cache 삭제"
fi
find . -name "*.pyc" -delete 2>/dev/null || true
echo "  • *.pyc 파일들 삭제"
echo -e "${GREEN}✅ AI 서비스 정리 완료${NC}"
cd ..

# 루트 정리
echo -e "${BLUE}🗂️ 루트 디렉토리 정리...${NC}"
if [ -f "temp_readme.md" ]; then
    rm temp_readme.md
    echo "  • 임시 파일 삭제"
fi

echo ""
echo -e "${GREEN}🎉 모든 서비스 정리 완료!${NC}"
echo ""
echo -e "${YELLOW}💡 다시 설정하려면 'npm run setup'을 실행하세요.${NC}"
echo ""
