#!/bin/bash

echo "🖼️ 프론트엔드 배포 시작..."

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 에러 처리
set -e

ENVIRONMENT=${1:-staging}

echo -e "${BLUE}📦 프론트엔드 빌드...${NC}"
cd frontend

# 환경별 환경변수 설정
if [ "$ENVIRONMENT" = "production" ]; then
    export VITE_API_BASE_URL="https://api.pipy.me"
else
    export VITE_API_BASE_URL="https://staging-api.pipy.me"
fi

# 의존성 설치 및 빌드
npm ci
npm run build

echo -e "${BLUE}🚀 Firebase에 배포...${NC}"

# Firebase 프로젝트 설정
if [ "$ENVIRONMENT" = "production" ]; then
    FIREBASE_PROJECT="pipy-prod"
else
    FIREBASE_PROJECT="pipy-staging"
fi

# Firebase 배포
firebase use $FIREBASE_PROJECT
firebase deploy --only hosting

echo -e "${GREEN}✅ 프론트엔드 배포 완료!${NC}"

if [ "$ENVIRONMENT" = "production" ]; then
    echo "🌐 URL: https://app.pipy.me"
else
    echo "🌐 URL: https://staging-app.pipy.me"
fi

cd ..


