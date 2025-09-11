#!/bin/bash

echo "🤖 AI 서비스 배포 시작..."

# 색상 정의
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 에러 처리
set -e

ENVIRONMENT=${1:-staging}

echo -e "${BLUE}🐍 AI 서비스 준비...${NC}"
cd ai

# 의존성 확인
python3 -m pip install -r requirements.txt

echo -e "${BLUE}🐳 Docker 이미지 빌드...${NC}"

# Docker 이미지 빌드
docker build -f Dockerfile.prod -t pipy-ai:latest .

# GCP 프로젝트 설정
if [ "$ENVIRONMENT" = "production" ]; then
    GCP_PROJECT="pipy-prod"
    SERVICE_NAME="pipy-ai"
else
    GCP_PROJECT="pipy-staging"
    SERVICE_NAME="pipy-ai-staging"
fi

echo -e "${BLUE}📤 Google Container Registry에 푸시...${NC}"

# GCR에 이미지 태그 및 푸시
docker tag pipy-ai:latest gcr.io/$GCP_PROJECT/pipy-ai:latest
docker push gcr.io/$GCP_PROJECT/pipy-ai:latest

echo -e "${BLUE}🚀 Cloud Run에 배포...${NC}"

# Cloud Run 배포
gcloud run deploy $SERVICE_NAME \
  --image gcr.io/$GCP_PROJECT/pipy-ai:latest \
  --platform managed \
  --region asia-northeast1 \
  --allow-unauthenticated \
  --memory 2Gi \
  --cpu 2 \
  --max-instances 5 \
  --timeout 300 \
  --set-env-vars="PORT=8000" \
  --project $GCP_PROJECT

echo -e "${GREEN}✅ AI 서비스 배포 완료!${NC}"

# 배포된 URL 가져오기
SERVICE_URL=$(gcloud run services describe $SERVICE_NAME --platform managed --region asia-northeast1 --format 'value(status.url)' --project $GCP_PROJECT)
echo "🌐 URL: $SERVICE_URL"
echo "📚 API 문서: $SERVICE_URL/docs"

cd ..


