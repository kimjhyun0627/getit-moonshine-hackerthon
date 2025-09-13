<div align='center'>
<img width="256" alt="sbArtboard 2" src="https://github.com/user-attachments/assets/4a8a4b7b-d477-42b6-afb1-e81337c31e9a" />
</div>

<h1 align="center">PIPY: 플로우 기반 생성형 AI 통합 플랫폼 </br> </h1>

<div align='center'>
<img width="968" alt="image" src="https://github.com/user-attachments/assets/49799c5c-f56d-45cf-9ea7-b6dae145ea11" />

</br> 다양한 생성형 AI 도구를 쉽게 탐색하고 연결할 수 있는 시각적 노드 기반 워크플로우 플랫폼입니다. <br/> 통합 마켓플레이스와 직관적인 프롬프트 분석 기능으로 코딩 없이도 누구나 맞춤형 AI 워크플로우를 만들 수 있습니다.

🔗 **프로토타입 링크**: [https://pipy.me](https://pipy.me)  

## 목차

1. [개요](#개요)
2. [제안하는 솔루션](#제안하는-솔루션)
3. [주요 기능](#주요-기능)
4. [아키텍처](#아키텍처)
5. [기술 스택](#기술-스택)
6. [화면](#화면)
7. [확장 가능성](#확장-가능성)
8. [마무리](#마무리)

## 개요

### 생성형 AI 도구의 파편화 문제

현재 12,000개 이상의 생성형 AI 서비스가 존재하며, 매일 약 50개의 새로운 도구가 등장하고 30개가 사라지고 있습니다(OpenTools, Futurepedia 기준). 하지만 이런 풍부한 선택지에도 불구하고 명확한 문제가 있습니다. AI Index Report 2024에 따르면, 단 5%의 사용자만이 10개 이상의 도구를 활용하고, 나머지 95%는 1~2개의 주요 플랫폼에만 의존하고 있습니다.

이런 격차를 해결하기 위해 PIPY는 다양한 AI 도구를 하나의 플랫폼에서 쉽게 발견하고 연결할 수 있는 통합 마켓플레이스를 제안합니다.

## 제안하는 솔루션

<img width="600" alt="image" src="https://github.com/user-attachments/assets/e8893612-4aa1-4cd2-bdef-00a6bd814b00" />

</br> 직관적인 시각적 인터페이스를 통해 여러 AI 도구를 쉽게 발견하고 연결할 수 있습니다. 복잡한 프롬프트는 자동으로 분석하고 단순화하여 더 나은 결과를 만들어냅니다. 초보자부터 전문가까지 누구나 코드 없이 맞춤형 AI 워크플로우를 구축할 수 있습니다.

## 주요 기능

 **[ 노드 기반 워크플로우 ]**  
   드래그 앤 드롭으로 노드를 연결하여 AI 워크플로우를 시각적으로 구성할 수 있습니다. 복잡한 텍스트 명령어 대신 직관적인 방식으로 여러 AI 도구를 연결하고 활용할 수 있습니다.

 **[ 프롬프트 분석 ]**  
   복잡한 프롬프트를 자동으로 분석하여 이해하기 쉬운 구성 요소로 나누어 줍니다.

<img width="600" alt="image" src="https://github.com/user-attachments/assets/7c990bd5-aa4b-4a12-9706-8ac230f80db7" />

 **[ AI 콘텐츠 생성 ]**  
   여러 프롬프트를 조합하여 원하는 창작물을 생성할 수 있습니다.

<img width="600" alt="image" src="https://github.com/user-attachments/assets/336b579c-6106-42c2-802a-e5677a50f73d" />

 **[ AI 도구 마켓플레이스 ]**  
   내장 마켓플레이스에서 새로운 AI 도구를 찾고 추가하여 워크플로우를 확장할 수 있습니다.

## 아키텍처

<img width="600" alt="image" src="https://github.com/user-attachments/assets/a5247475-28fe-4a4b-bbb7-4811687ad2f3" />

## 기술 스택

### 백엔드

| 기술                               | 설명                                                                     |
|------------------------------------|-------------------------------------------------------------------------|
| Java & Spring Boot                 | 데이터 처리 담당                                                         |
| MySQL                              | 노드 및 프로젝트 정보 저장                                               |
| Google Cloud Storage               | 생성된 출력 데이터 저장                                                   |
| GCP Compute Engine                 | 확장 가능한 가상 머신에서 배포                                            |

### 프론트엔드

| 기술                               | 설명                                                                     |
|------------------------------------|-------------------------------------------------------------------------|
| TypeScript & React.js              | 동적이고 컴포넌트 기반의 사용자 인터페이스 구축                           |
| Vite.js                            | 빠른 개발과 최적화된 빌드 성능                                            |
| Tailwind CSS                       | 유틸리티 우선 클래스로 빠른 UI 개발                                       |
| React Flow                         | 노드 기반 대화형 워크플로우 편집기                                        |
| Google Firebase                    | 빠르고 간단한 프론트엔드 배포                                             |

### AI

| 기술                               | 설명                                                                     |
|------------------------------------|-------------------------------------------------------------------------|
| Gemini API                          | 이미지 생성 및 프롬프트 분석                                             |
| Python & FastAPI                   | 경량의 고성능 AI 서비스 엔드포인트                                        |
| GCP Compute Engine                 | 확장 가능한 AI 서비스 배포                                               |

## 화면

### 📊 대시보드

<img width="600" alt="image" src="https://github.com/user-attachments/assets/97a5ac02-9450-455e-a505-03b24ea1e39f" />
<img width="600" alt="image" src="https://github.com/user-attachments/assets/e0e59ab0-bf93-4e10-8c19-a9839de74205" />

대시보드에서 바로 새 프로젝트를 만들 수 있습니다:

<img width="600" alt="image" src="https://github.com/user-attachments/assets/50f072e0-ceee-446c-8096-5b7b90e1ee5b" />

### 🎨 캔버스

<img width="600" alt="image" src="https://github.com/user-attachments/assets/520a3360-a9ce-4615-b998-4f917697c333" />

캔버스에서 노드를 만들고 연결선으로 이어 AI 워크플로우를 직관적으로 설계할 수 있습니다.

<img width="600" alt="image" src="https://github.com/user-attachments/assets/a8122edc-34b8-4fe2-a63a-6385b769c4cb" />

### 🔐 로그인

<img width="600" alt="image" src="https://github.com/user-attachments/assets/af991374-9d07-4e1d-a392-970f1e260603" />

## 확장 가능성

 **[ AI 도구 확장 ]**
   
현재는 이미지 생성에 집중하고 있지만, 앞으로 비디오, 오디오, 텍스트 등 다양한 AI 도구를 추가할 수 있습니다.

 **[ AI 도구 마켓플레이스 ]**
   
다양한 회사와 스타트업이 자신의 AI 도구를 등록할 수 있는 마켓플레이스를 만들 수 있습니다. 사용자는 필요한 도구를 구매해서 워크플로우에 바로 추가할 수 있습니다.

 **[ 노드 간 데이터 연결 ]**
   
현재는 AI 도구의 결과를 다른 노드의 입력으로 사용할 수 없습니다. 더 복합적인 워크플로우를 위해 노드 간 자유로운 데이터 흐름을 지원할 예정입니다.

## 마무리

PIPY의 핵심은 **쉬운 연결과 통합**입니다. 기술 지식이 없어도 누구나 생성형 AI 워크플로우를 만들고 확장할 수 있는 플랫폼을 만들고 있습니다. 직관적인 시각적 도구와 통합 마켓플레이스를 통해 빠르게 발전하는 AI 생태계에서 창의성과 혁신을 지원합니다.

창의성과 기술이 자연스럽게 만나는 미래를 함께 만들어가요. ✨
