#!/bin/bash

echo "🚀 PIPY 개발 환경 설정 시작..."
echo ""

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 에러 처리
set -e

# Frontend 설정
echo -e "${BLUE}📦 프론트엔드 의존성 설치...${NC}"
cd frontend
if command -v npm &> /dev/null; then
    npm install
    echo -e "${GREEN}✅ 프론트엔드 의존성 설치 완료${NC}"
else
    echo -e "${RED}❌ npm이 설치되지 않았습니다. Node.js를 설치해주세요.${NC}"
    exit 1
fi
cd ..

# Backend 설정  
echo -e "${BLUE}☕ 백엔드 의존성 설치...${NC}"
cd backend
if [ -f "./gradlew" ]; then
    chmod +x ./gradlew
    ./gradlew build -x test
    echo -e "${GREEN}✅ 백엔드 의존성 설치 완료${NC}"
else
    echo -e "${RED}❌ gradlew 파일을 찾을 수 없습니다.${NC}"
    exit 1
fi
cd ..

# AI 서비스 설정
echo -e "${BLUE}🐍 AI 서비스 의존성 설치...${NC}"
cd ai
if command -v python3 &> /dev/null; then
    python3 -m pip install -r requirements.txt
    echo -e "${GREEN}✅ AI 서비스 의존성 설치 완료${NC}"
elif command -v python &> /dev/null; then
    python -m pip install -r requirements.txt
    echo -e "${GREEN}✅ AI 서비스 의존성 설치 완료${NC}"
else
    echo -e "${RED}❌ Python이 설치되지 않았습니다. Python 3.9+ 를 설치해주세요.${NC}"
    exit 1
fi
cd ..

echo ""
echo -e "${GREEN}🎉 설정 완료!${NC}"
echo ""
echo -e "${YELLOW}다음 단계:${NC}"
echo "1. 환경변수 파일(.env) 설정"
echo "2. MySQL 데이터베이스 준비"
echo "3. Google API 키 설정"
echo ""
echo -e "${BLUE}서비스 시작:${NC}"
echo "  npm run start:all     # 모든 서비스 시작"
echo "  npm run start:frontend # 프론트엔드만 시작"
echo "  npm run start:backend  # 백엔드만 시작"
echo "  npm run start:ai       # AI 서비스만 시작"
echo ""
