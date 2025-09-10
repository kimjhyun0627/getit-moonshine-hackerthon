# 🚀 PIPY 개발 가이드

## 📋 필수 요구사항

- **Node.js** 18+
- **Java** 21+
- **Python** 3.9+
- **MySQL** 8.0+
- **Docker** (선택사항)

## 🏗️ 초기 설정

### 1. 의존성 설치
```bash
# 모든 서비스의 의존성을 한번에 설치
npm run setup
```

### 2. 환경변수 설정
```bash
# 환경변수 템플릿 복사
cp env.example .env

# 각 서비스별 환경변수 설정
cp env.example frontend/.env
cp env.example backend/.env
cp env.example ai/.env
```

### 3. 데이터베이스 설정
```bash
# MySQL 서버 시작
mysql -u root -p

# 데이터베이스 생성
CREATE DATABASE pipy_db;
```

## 🚀 개발 서버 실행

### 모든 서비스 동시 실행
```bash
npm run start:all
```

### 개별 서비스 실행
```bash
# 프론트엔드만 (포트 5173)
npm run start:frontend

# 백엔드만 (포트 3000)
npm run start:backend

# AI 서비스만 (포트 8000)
npm run start:ai
```

### Docker 환경 실행
```bash
# 모든 서비스 + MySQL을 Docker로 실행
npm run docker:up

# 종료
npm run docker:down
```

## 🏗️ 빌드

### 모든 서비스 빌드
```bash
npm run build:all
```

### 개별 서비스 빌드
```bash
npm run build:frontend
npm run build:backend
# AI 서비스는 Python이므로 별도 빌드 불필요
```

## 🧹 정리

### 모든 빌드 파일 및 의존성 정리
```bash
npm run clean
```

## 📁 프로젝트 구조

```
pipy-monorepo/
├── 🖼️ frontend/          # React + TypeScript
│   ├── src/
│   ├── package.json
│   └── vite.config.ts
├── ☕ backend/           # Spring Boot + Java
│   ├── src/
│   ├── build.gradle
│   └── gradlew
├── 🤖 ai/               # FastAPI + Python
│   ├── app/
│   ├── main.py
│   └── requirements.txt
├── 📚 docs/             # 문서
├── 🔧 scripts/          # 개발 스크립트
├── 🌐 shared/           # 공유 리소스
├── docker-compose.yml   # Docker 설정
└── package.json         # 루트 패키지 설정
```

## 🌐 API 엔드포인트

### 프론트엔드
- **URL**: http://localhost:5173
- **개발 서버**: Vite

### 백엔드 API
- **URL**: http://localhost:3000
- **Swagger UI**: http://localhost:3000/swagger-ui.html
- **주요 엔드포인트**:
  - `GET /projects` - 프로젝트 목록
  - `POST /projects` - 프로젝트 생성
  - `POST /nodes/analyze` - 텍스트 분석
  - `POST /nodes/generate/image` - 이미지 생성

### AI 서비스
- **URL**: http://localhost:8000
- **API 문서**: http://localhost:8000/docs
- **주요 엔드포인트**:
  - `POST /analyze` - 프롬프트 분석
  - `POST /generate/image` - 이미지 생성

## 🔧 개발 팁

### 환경변수 우선순위
1. 시스템 환경변수
2. `.env` 파일
3. 기본값

### 로그 확인
```bash
# 백엔드 로그
cd backend && ./gradlew bootRun --args='--spring.profiles.active=local'

# AI 서비스 로그
cd ai && python main.py

# 프론트엔드는 브라우저 개발자 도구에서 확인
```

### 데이터베이스 마이그레이션
- Flyway가 자동으로 처리
- 마이그레이션 파일 위치: `backend/src/main/resources/db/migration/`

### 핫 리로드
- **프론트엔드**: Vite가 자동으로 핫 리로드
- **백엔드**: Spring Boot DevTools 활성화됨
- **AI 서비스**: 코드 변경 시 수동 재시작 필요

## 🐛 트러블슈팅

### 포트 충돌
```bash
# 사용 중인 포트 확인
lsof -i :5173  # 프론트엔드
lsof -i :3000  # 백엔드
lsof -i :8000  # AI 서비스

# 프로세스 종료
kill -9 <PID>
```

### 의존성 문제
```bash
# 모든 의존성 재설치
npm run clean
npm run setup
```

### 데이터베이스 연결 오류
1. MySQL 서버가 실행 중인지 확인
2. 데이터베이스가 생성되었는지 확인
3. 환경변수가 올바른지 확인

## 📝 코딩 컨벤션

### 프론트엔드 (TypeScript)
- ESLint + Prettier 사용
- 컴포넌트는 PascalCase
- 파일명은 kebab-case

### 백엔드 (Java)
- Google Java Style Guide 준수
- 패키지명은 소문자
- 클래스명은 PascalCase

### AI 서비스 (Python)
- PEP 8 스타일 가이드 준수
- 함수명은 snake_case
- 클래스명은 PascalCase

## 🚀 배포

각 서비스별 배포 가이드는 `docs/deployment/` 디렉토리를 참고하세요.
