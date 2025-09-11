#!/bin/bash

echo "☕ 백엔드 배포 시작..."

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 에러 처리
set -e

ENVIRONMENT=${1:-staging}

echo -e "${BLUE}🏗️ 백엔드 빌드...${NC}"
cd backend

# Gradle 빌드
./gradlew build -x test

echo -e "${BLUE}🐳 Docker 이미지 빌드...${NC}"

# Docker 이미지 빌드
docker build -f Dockerfile.prod -t pipy-backend:latest .

# GCP 프로젝트 설정
if [ "$ENVIRONMENT" = "production" ]; then
    GCP_PROJECT="pipy-prod"
    SERVICE_NAME="pipy-backend"
else
    GCP_PROJECT="pipy-staging"
    SERVICE_NAME="pipy-backend-staging"
fi

echo -e "${BLUE}📤 Google Container Registry에 푸시...${NC}"

# GCR에 이미지 태그 및 푸시
docker tag pipy-backend:latest gcr.io/$GCP_PROJECT/pipy-backend:latest
docker push gcr.io/$GCP_PROJECT/pipy-backend:latest

echo -e "${BLUE}🚀 Cloud Run에 배포...${NC}"

# Cloud Run 배포
gcloud run deploy $SERVICE_NAME \
  --image gcr.io/$GCP_PROJECT/pipy-backend:latest \
  --platform managed \
  --region asia-northeast1 \
  --allow-unauthenticated \
  --memory 1Gi \
  --cpu 1 \
  --max-instances 10 \
  --set-env-vars="SPRING_PROFILES_ACTIVE=main" \
  --project $GCP_PROJECT

echo -e "${GREEN}✅ 백엔드 배포 완료!${NC}"

# 배포된 URL 가져오기
SERVICE_URL=$(gcloud run services describe $SERVICE_NAME --platform managed --region asia-northeast1 --format 'value(status.url)' --project $GCP_PROJECT)
echo "🌐 URL: $SERVICE_URL"

cd ..


