# 🌐 Google Cloud Platform 설정 가이드

## 📋 필요한 GCP 서비스

PIPY 프로젝트에서 사용하는 GCP 서비스들:

1. **Cloud Run** - 백엔드 및 AI 서비스 배포
2. **Cloud Storage** - 파일 저장 (이미지, 썸네일 등)
3. **Container Registry** - Docker 이미지 저장
4. **Cloud SQL** - MySQL 데이터베이스 (선택사항)
5. **OAuth 2.0** - Google 소셜 로그인

## 🚀 초기 설정

### 1. GCP 프로젝트 생성
```bash
# gcloud CLI 설치 후
gcloud auth login
gcloud projects create pipy-prod --name="PIPY Production"
gcloud config set project pipy-prod
```

### 2. 필요한 API 활성화
```bash
# 필수 API들 활성화
gcloud services enable run.googleapis.com
gcloud services enable containerregistry.googleapis.com
gcloud services enable cloudbuild.googleapis.com
gcloud services enable storage.googleapis.com
gcloud services enable sqladmin.googleapis.com
```

### 3. 서비스 계정 생성
```bash
# 서비스 계정 생성
gcloud iam service-accounts create pipy-service-account \
  --display-name="PIPY Service Account"

# 필요한 권한 부여
gcloud projects add-iam-policy-binding pipy-prod \
  --member="serviceAccount:pipy-service-account@pipy-prod.iam.gserviceaccount.com" \
  --role="roles/storage.admin"

gcloud projects add-iam-policy-binding pipy-prod \
  --member="serviceAccount:pipy-service-account@pipy-prod.iam.gserviceaccount.com" \
  --role="roles/cloudsql.client"

# 키 파일 생성
gcloud iam service-accounts keys create ./keys/pipy-service-account.json \
  --iam-account=pipy-service-account@pipy-prod.iam.gserviceaccount.com
```

## 🗄️ Cloud Storage 설정

### 1. 버킷 생성
```bash
# 스토리지 버킷 생성
gsutil mb -p pipy-prod -c STANDARD -l asia-northeast1 gs://pipy-storage-prod

# 공개 읽기 권한 설정 (썸네일 등을 위해)
gsutil iam ch allUsers:objectViewer gs://pipy-storage-prod
```

### 2. CORS 설정
```bash
# CORS 설정 파일 생성
cat > cors.json << EOF
[
  {
    "origin": ["https://app.pipy.me", "http://localhost:5173"],
    "method": ["GET", "HEAD", "POST", "PUT", "DELETE"],
    "responseHeader": ["Content-Type", "Access-Control-Allow-Origin"],
    "maxAgeSeconds": 3600
  }
]
EOF

# CORS 설정 적용
gsutil cors set cors.json gs://pipy-storage-prod
```

## 🔐 OAuth 2.0 설정

### 1. OAuth 동의 화면 설정
1. [Google Cloud Console](https://console.cloud.google.com/) 접속
2. "API 및 서비스" → "OAuth 동의 화면"
3. 외부 사용자 유형 선택
4. 앱 정보 입력:
   - 앱 이름: PIPY
   - 사용자 지원 이메일: your-email@domain.com
   - 개발자 연락처 정보: your-email@domain.com

### 2. OAuth 2.0 클라이언트 ID 생성
1. "사용자 인증 정보" → "사용자 인증 정보 만들기" → "OAuth 클라이언트 ID"
2. 애플리케이션 유형: 웹 애플리케이션
3. 승인된 자바스크립트 출처:
   - `https://app.pipy.me`
   - `http://localhost:5173` (개발용)
4. 승인된 리디렉션 URI:
   - `https://api.pipy.me/login/oauth2/code/google`
   - `http://localhost:3000/login/oauth2/code/google` (개발용)

## 🗃️ Cloud SQL 설정 (선택사항)

### 1. Cloud SQL 인스턴스 생성
```bash
# MySQL 인스턴스 생성
gcloud sql instances create pipy-db-prod \
  --database-version=MYSQL_8_0 \
  --tier=db-f1-micro \
  --region=asia-northeast1 \
  --storage-type=SSD \
  --storage-size=10GB

# 데이터베이스 생성
gcloud sql databases create pipy_db --instance=pipy-db-prod

# 사용자 생성
gcloud sql users create pipy-user \
  --instance=pipy-db-prod \
  --password=your-secure-password
```

### 2. 연결 설정
```bash
# Cloud SQL Proxy 다운로드 (로컬 개발용)
wget https://dl.google.com/cloudsql/cloud_sql_proxy.linux.amd64 -O cloud_sql_proxy
chmod +x cloud_sql_proxy

# 프록시 실행
./cloud_sql_proxy -instances=pipy-prod:asia-northeast1:pipy-db-prod=tcp:3306
```

## 🚀 Cloud Run 배포 설정

### 1. 서비스 계정 권한 설정
```bash
# Cloud Run 서비스에 Storage 접근 권한 부여
gcloud run services add-iam-policy-binding pipy-backend \
  --member="serviceAccount:pipy-service-account@pipy-prod.iam.gserviceaccount.com" \
  --role="roles/storage.admin" \
  --region=asia-northeast1
```

### 2. 환경변수 설정
Cloud Run 배포 시 다음 환경변수들이 자동으로 설정됩니다:
- `GOOGLE_APPLICATION_CREDENTIALS` - 서비스 계정 키 파일 경로
- `GOOGLE_CLOUD_PROJECT` - GCP 프로젝트 ID

## 🔧 환경변수 요약

### GitHub Secrets에 설정할 값들:
```bash
# GCP 관련
GCP_PROJECT_ID=pipy-prod
GCP_SA_KEY=<서비스계정키JSON내용>

# Storage 관련
GOOGLE_STORAGE_BUCKET=pipy-storage-prod
PIPY_STORAGE_URL=https://storage.googleapis.com/pipy-storage-prod

# OAuth 관련
GOOGLE_CLIENT_ID=<OAuth클라이언트ID>
GOOGLE_CLIENT_SECRET=<OAuth클라이언트시크릿>

# 데이터베이스 관련 (Cloud SQL 사용 시)
DB_URL=jdbc:mysql://google/pipy_db?cloudSqlInstance=pipy-prod:asia-northeast1:pipy-db-prod&socketFactory=com.google.cloud.sql.mysql.SocketFactory
DB_USERNAME=pipy-user
DB_PASSWORD=<데이터베이스비밀번호>
```

## 🎯 배포 후 확인사항

### 1. 서비스 상태 확인
```bash
# Cloud Run 서비스 상태 확인
gcloud run services list --region=asia-northeast1

# 로그 확인
gcloud logs read --service=pipy-backend --region=asia-northeast1
```

### 2. Storage 접근 테스트
```bash
# 버킷 접근 테스트
gsutil ls gs://pipy-storage-prod

# 파일 업로드 테스트
echo "test" > test.txt
gsutil cp test.txt gs://pipy-storage-prod/
```

## 🔒 보안 고려사항

1. **서비스 계정 키 관리**
   - 키 파일을 안전한 곳에 보관
   - 정기적으로 키 로테이션
   - 최소 권한 원칙 적용

2. **네트워크 보안**
   - VPC 설정으로 내부 통신 보안
   - Cloud Armor로 DDoS 방어

3. **데이터 암호화**
   - 저장 데이터 암호화 (기본 활성화)
   - 전송 중 데이터 암호화 (HTTPS)

이제 GCP 설정이 완료되었습니다! 🎉


