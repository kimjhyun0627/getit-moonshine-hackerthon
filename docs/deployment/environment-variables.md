# 🔐 배포용 환경변수 완전 가이드

## 📋 GitHub Secrets 설정 체크리스트

### 🐳 **Docker Hub 관련** (필수)
```bash
DOCKERHUB_USERNAME          # Docker Hub 사용자명
DOCKERHUB_TOKEN            # Docker Hub 액세스 토큰
```

### ☁️ **Google Cloud Platform 관련** (필수)
```bash
GCP_PROJECT_ID             # GCP 프로젝트 ID
GCP_SA_KEY                 # GCP 서비스 계정 키 (JSON 형태) - Cloud Run용
GCP_KEY                    # GCP 서비스 계정 키 (JSON 형태) - 백엔드 Storage 접근용
```

### 🖥️ **GCP Compute Engine SSH 관련** (VM 배포 시 필수)
```bash
GCP_SSH_KEY                # GCP VM 접속용 SSH 개인키
GCP_HOST                   # GCP VM IP 주소 또는 호스트명
GCP_USERNAME               # GCP VM 사용자명 (예: pipy0627)
GCP_HOME_PATH              # GCP VM 내 배포 경로 (예: /home/pipy0627)
```

### 🔥 **Firebase 관련** (프론트엔드 배포 시 필수)
```bash
FIREBASE_SERVICE_ACCOUNT   # Firebase 서비스 계정 키 (JSON)
FIREBASE_PROJECT_ID        # Firebase 프로젝트 ID
```

### 🗄️ **데이터베이스 관련** (필수)
```bash
DB_URL                     # MySQL 연결 URL
DB_USERNAME                # MySQL 사용자명  
DB_PASSWORD                # MySQL 비밀번호
```

### 🔑 **OAuth2 관련** (필수)
```bash
GOOGLE_CLIENT_ID           # Google OAuth2 클라이언트 ID
GOOGLE_CLIENT_SECRET       # Google OAuth2 클라이언트 시크릿
```

### 🗂️ **Google Cloud Storage 관련** (필수)
```bash
GOOGLE_STORAGE_BUCKET      # GCS 버킷 이름
PIPY_STORAGE_URL          # GCS 버킷 URL
```

### 🤖 **AI 서비스 관련** (필수)
```bash
GEMINI_API_KEY            # Google Gemini API 키
PIPY_API_KEY              # 내부 API 인증 키
PIPY_AI_URL               # AI 서비스 URL (예: https://ai.pipy.me)
```


### 📦 **Docker 이미지 관련** (Docker 배포 시 필수)
```bash
DOCKER_IMAGE              # Docker 이미지 이름 (서비스별로 다름)
# 예시:
# - 백엔드: username/pipy-backend
# - AI: username/pipy-ai
```

### 📄 **환경변수 묶음** (기존 방식 호환)
```bash
ENV                       # 전체 .env 파일 내용을 하나의 Secret으로 관리
```

## 🏗️ 배포 방식별 필요 환경변수

### 1️⃣ **GCP Compute Engine + Docker 방식** (기존 방식)
```bash
# GitHub Secrets에 필요:
DOCKERHUB_USERNAME
DOCKERHUB_TOKEN
GCP_SSH_KEY
GCP_HOST  
GCP_USERNAME
GCP_HOME_PATH
GCP_KEY                    # 백엔드용 GCP 서비스 계정 키
ENV                        # 전체 .env 내용

# .env 파일에 필요:
- 모든 애플리케이션 환경변수들
- DOCKER_IMAGE (서비스별)
```

### 2️⃣ **Cloud Run 방식** (권장)
```bash
# GitHub Secrets에 필요:
GCP_SA_KEY                 # Cloud Run 배포용
GCP_PROJECT_ID
DB_URL
DB_USERNAME
DB_PASSWORD
GOOGLE_CLIENT_ID
GOOGLE_CLIENT_SECRET
GOOGLE_STORAGE_BUCKET
PIPY_STORAGE_URL
GEMINI_API_KEY
PIPY_API_KEY
```

### 3️⃣ **Firebase Hosting (프론트엔드)**
```bash
# GitHub Secrets에 필요:
FIREBASE_SERVICE_ACCOUNT
FIREBASE_PROJECT_ID
VITE_API_BASE_URL          # 백엔드 API URL
```

## 📝 설정 방법

### GitHub Secrets 설정
1. GitHub 레포지토리 → Settings → Secrets and variables → Actions
2. "New repository secret" 클릭
3. 위 목록의 환경변수들을 하나씩 추가

### .env 파일 생성 (로컬 개발용)
```bash
# 루트 디렉토리에서
cp env.example .env
# 실제 값들로 수정
```

## 🚨 중요 주의사항

### 1. **GCP 키 파일 관리**
- `GCP_KEY`와 `GCP_SA_KEY`는 JSON 형태의 서비스 계정 키
- 개행문자 포함하여 전체 JSON을 복사해야 함
- 키 파일은 절대 Git에 커밋하지 말 것

### 2. **Docker 이미지 이름**
- 서비스별로 다른 이미지 이름 사용
- Docker Hub 사용자명 포함 필요
- 예: `username/pipy-backend`, `username/pipy-ai`

### 3. **URL 설정**
- 프로덕션 환경에서는 실제 도메인 사용
- CORS 설정과 일치해야 함
- HTTPS 사용 권장


## ✅ 설정 완료 체크리스트

- [ ] Docker Hub 계정 및 토큰 생성
- [ ] GCP 프로젝트 및 서비스 계정 생성
- [ ] GCS 버킷 생성 및 권한 설정
- [ ] MySQL 데이터베이스 준비
- [ ] Google OAuth2 클라이언트 생성
- [ ] Gemini API 키 발급
- [ ] Firebase 프로젝트 생성 (프론트엔드용)
- [ ] GCP VM 생성 및 SSH 키 설정 (VM 배포 시)
- [ ] GitHub Secrets에 모든 환경변수 추가
- [ ] 로컬 .env 파일 생성 및 설정

이제 모든 배포 방식에 대한 환경변수가 준비되었습니다! 🎉
