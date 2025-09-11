#!/bin/bash

echo "🚀 PIPY 전체 서비스 배포 시작..."
echo ""

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 에러 처리
set -e

# 환경 확인
if [ "$1" != "production" ] && [ "$1" != "staging" ]; then
    echo -e "${RED}❌ 환경을 지정해주세요: production 또는 staging${NC}"
    echo "사용법: ./deploy-all.sh [production|staging]"
    exit 1
fi

ENVIRONMENT=$1
echo -e "${BLUE}📋 배포 환경: ${ENVIRONMENT}${NC}"

# 확인 프롬프트
echo -e "${YELLOW}⚠️  ${ENVIRONMENT} 환경에 배포하시겠습니까? (y/N)${NC}"
read -r confirmation
if [[ $confirmation != [yY] ]]; then
    echo "배포가 취소되었습니다."
    exit 0
fi

echo ""
echo -e "${BLUE}🏗️ 모든 서비스 빌드 중...${NC}"

# 모든 서비스 빌드
./scripts/build-all.sh

echo ""
echo -e "${BLUE}🐳 Docker 이미지 빌드 중...${NC}"

# Docker 이미지 빌드
if [ "$ENVIRONMENT" = "production" ]; then
    COMPOSE_FILE="docker-compose.prod.yml"
else
    COMPOSE_FILE="docker-compose.yml"
fi

docker-compose -f $COMPOSE_FILE build

echo ""
echo -e "${BLUE}🚀 서비스 배포 중...${NC}"

# 프론트엔드 배포
echo -e "${BLUE}🖼️ 프론트엔드 배포...${NC}"
./scripts/deploy-frontend.sh $ENVIRONMENT

# 백엔드 배포
echo -e "${BLUE}☕ 백엔드 배포...${NC}"
./scripts/deploy-backend.sh $ENVIRONMENT

# AI 서비스 배포
echo -e "${BLUE}🤖 AI 서비스 배포...${NC}"
./scripts/deploy-ai.sh $ENVIRONMENT

echo ""
echo -e "${GREEN}🎉 모든 서비스 배포 완료!${NC}"
echo ""
echo -e "${BLUE}📋 배포된 서비스:${NC}"

if [ "$ENVIRONMENT" = "production" ]; then
    echo "  • 프론트엔드: https://app.pipy.me"
    echo "  • 백엔드 API: https://api.pipy.me"
    echo "  • AI 서비스: https://ai.pipy.me"
else
    echo "  • 프론트엔드: https://staging-app.pipy.me"
    echo "  • 백엔드 API: https://staging-api.pipy.me"
    echo "  • AI 서비스: https://staging-ai.pipy.me"
fi

echo ""
echo -e "${YELLOW}💡 배포 상태 확인:${NC}"
echo "  • GitHub Actions: https://github.com/your-org/pipy-monorepo/actions"
echo "  • 모니터링 대시보드: https://monitoring.pipy.me"
echo ""


