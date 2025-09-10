# 🚀 PIPY 배포 가이드

## 📋 배포 옵션 개요

PIPY 모노레포는 다음과 같은 배포 방식을 지원합니다:

1. **개별 서비스 배포** - 각 서비스를 독립적으로 배포
2. **Docker 컨테이너 배포** - 모든 서비스를 컨테이너화
3. **Kubernetes 배포** - 확장성을 위한 오케스트레이션
4. **클라우드 네이티브 배포** - GCP 서비스 활용

## 🎯 서비스별 배포 방법

### 🖼️ 프론트엔드 배포

#### Firebase Hosting (추천)
```bash
# 1. Firebase CLI 설치
npm install -g firebase-tools

# 2. 프로젝트 빌드
npm run build:frontend

# 3. Firebase 프로젝트 초기화
cd frontend
firebase init hosting

# 4. 배포
firebase deploy --only hosting
```

#### Vercel 배포
```bash
# 1. Vercel CLI 설치
npm install -g vercel

# 2. 프론트엔드 디렉토리에서 배포
cd frontend
vercel --prod
```

#### Netlify 배포
```bash
# 1. 빌드
npm run build:frontend

# 2. Netlify CLI로 배포
cd frontend
netlify deploy --prod --dir=dist
```

### ☕ 백엔드 배포

#### GCP Compute Engine
```bash
# 1. 백엔드 빌드
npm run build:backend

# 2. JAR 파일을 서버로 전송
scp backend/build/libs/*.jar user@your-server:/app/

# 3. 서버에서 실행
ssh user@your-server
cd /app
java -jar *.jar --spring.profiles.active=main
```

#### Docker로 배포
```bash
# 1. Docker 이미지 빌드
cd backend
docker build -t pipy-backend .

# 2. 컨테이너 실행
docker run -d \
  --name pipy-backend \
  -p 3000:3000 \
  --env-file .env \
  pipy-backend
```

#### Google Cloud Run
```bash
# 1. gcloud CLI 설정
gcloud auth login
gcloud config set project YOUR_PROJECT_ID

# 2. 컨테이너 이미지 빌드 및 푸시
cd backend
gcloud builds submit --tag gcr.io/YOUR_PROJECT_ID/pipy-backend

# 3. Cloud Run에 배포
gcloud run deploy pipy-backend \
  --image gcr.io/YOUR_PROJECT_ID/pipy-backend \
  --platform managed \
  --region asia-northeast1 \
  --allow-unauthenticated
```

### 🤖 AI 서비스 배포

#### GCP Compute Engine
```bash
# 1. 서버에 코드 전송
rsync -av ai/ user@your-server:/app/ai/

# 2. 서버에서 설정
ssh user@your-server
cd /app/ai
python3 -m pip install -r requirements.txt

# 3. 서비스 실행
python3 main.py
```

#### Docker로 배포
```bash
# 1. Docker 이미지 빌드
cd ai
docker build -t pipy-ai .

# 2. 컨테이너 실행
docker run -d \
  --name pipy-ai \
  -p 8000:8000 \
  --env-file .env \
  pipy-ai
```

## 🐳 통합 Docker 배포

### 개발 환경
```bash
# 모든 서비스 + 데이터베이스 실행
docker-compose up --build
```

### 프로덕션 환경
```bash
# 프로덕션용 docker-compose 파일 생성 후
docker-compose -f docker-compose.prod.yml up -d
```

## ☸️ Kubernetes 배포

Kubernetes 배포 가이드는 [kubernetes.md](./kubernetes.md)를 참고하세요.

## 🌐 도메인 및 SSL 설정

### 도메인 연결
1. DNS 설정에서 A 레코드 추가
2. 각 서비스별 서브도메인 설정:
   - `app.pipy.me` → 프론트엔드
   - `api.pipy.me` → 백엔드
   - `ai.pipy.me` → AI 서비스

### SSL 인증서
```bash
# Let's Encrypt 사용
sudo certbot --nginx -d app.pipy.me -d api.pipy.me -d ai.pipy.me
```

## 📊 모니터링 설정

### 로그 수집
- **프론트엔드**: Vercel Analytics 또는 Google Analytics
- **백엔드**: ELK Stack 또는 Google Cloud Logging
- **AI 서비스**: Prometheus + Grafana


## 🔒 보안 설정

### 환경변수 관리

#### GitHub Actions에 필요한 Secrets
```bash
# Firebase 관련
FIREBASE_SERVICE_ACCOUNT      # Firebase 서비스 계정 키 (JSON)
FIREBASE_PROJECT_ID          # Firebase 프로젝트 ID

# Google Cloud Platform 관련
GCP_SA_KEY                   # GCP 서비스 계정 키 (JSON)
GCP_PROJECT_ID              # GCP 프로젝트 ID

# 데이터베이스 관련
DB_URL                      # MySQL 연결 URL
DB_USERNAME                 # MySQL 사용자명
DB_PASSWORD                 # MySQL 비밀번호

# OAuth2 관련
GOOGLE_CLIENT_ID            # Google OAuth2 클라이언트 ID
GOOGLE_CLIENT_SECRET        # Google OAuth2 클라이언트 시크릿

# Google Cloud Storage 관련
GOOGLE_STORAGE_BUCKET       # GCS 버킷 이름
PIPY_STORAGE_URL           # GCS 버킷 URL (https://storage.googleapis.com/버킷명)

# AI 서비스 관련
GEMINI_API_KEY             # Google Gemini API 키
PIPY_API_KEY               # 내부 API 인증 키
```

#### 클라우드 환경변수 관리
```bash
# Google Secret Manager 사용
gcloud secrets create pipy-env-vars --data-file=.env

# Kubernetes Secret 사용
kubectl create secret generic pipy-secrets --from-env-file=.env
```

### 방화벽 설정
```bash
# 필요한 포트만 개방
# 프론트엔드: 443 (HTTPS)
# 백엔드: 3000
# AI 서비스: 8000
# 데이터베이스: 3306 (내부 접근만)
```

## 🚀 배포 자동화

### GitHub Actions
CI/CD 파이프라인 설정은 [ci-cd.md](./ci-cd.md)를 참고하세요.

### 배포 스크립트
```bash
# 전체 서비스 배포
./scripts/deploy-all.sh

# 개별 서비스 배포
./scripts/deploy-frontend.sh
./scripts/deploy-backend.sh
./scripts/deploy-ai.sh
```

## 📈 확장 및 최적화

### 로드 밸런싱
- **프론트엔드**: CDN 활용 (CloudFlare, AWS CloudFront)
- **백엔드**: Application Load Balancer
- **AI 서비스**: 여러 인스턴스로 확장

### 데이터베이스 최적화
- **읽기 전용 복제본** 설정
- **연결 풀링** 최적화
- **인덱스** 최적화

## 🆘 트러블슈팅

### 일반적인 문제들
1. **포트 충돌**: 서비스별 포트 확인
2. **환경변수 누락**: 모든 필수 환경변수 설정 확인
3. **메모리 부족**: 서버 리소스 모니터링
4. **데이터베이스 연결 실패**: 네트워크 및 인증 정보 확인

### 로그 확인
```bash
# Docker 로그 확인
docker logs pipy-frontend
docker logs pipy-backend
docker logs pipy-ai

# 시스템 로그 확인
journalctl -u pipy-backend -f
```

---

각 배포 방식에 대한 자세한 가이드는 해당 문서를 참고하세요:
- [Firebase 배포](./firebase.md)
- [GCP 배포](./gcp.md)
- [Docker 배포](./docker.md)
- [Kubernetes 배포](./kubernetes.md)
- [CI/CD 설정](./ci-cd.md)
