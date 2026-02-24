# Portfolio: AI Agent 기반 포트폴리오 웹사이트 구축

> **백엔드 개발자 이동규** | dorameldk@gmail.com | [GitLab](https://gitlab.com/dominic2481207/Dominick)

---

## 1. 프로젝트 개요

| 항목 | 내용 |
|------|------|
| 프로젝트명 | 경력기술서 기반 포트폴리오 웹사이트 |
| 기간 | 2026.02.14 ~ 2026.02.24 |
| 유형 | 개인 프로젝트 (AI Agent 협업) |
| 목적 | AI 도구를 활용한 빠른 프로토타이핑 및 풀스택 웹 애플리케이션 구축 |
| 저장소 | GitLab (Public/Private 분리 운영) |

### 핵심 요약
- AI Agent(Claude Code)를 활용하여 이력서 데이터를 기반으로 포트폴리오 웹사이트를 구축
- 단순 AI 생성물이 아닌, 요구사항 정의 → 기술 의사결정 → 구현 → 검증 → 개선의 전체 개발 사이클을 직접 주도
- 총 21회의 프롬프트 이터레이션을 통해 점진적으로 기능을 확장하고, 모든 의사결정 과정을 문서화

---

## 2. 기술 스택

### Backend
| 기술 | 버전 | 용도 |
|------|------|------|
| Java | 17 | 메인 언어 |
| Spring Boot | 3.2.5 | 웹 애플리케이션 프레임워크 |
| MyBatis | 3.0.3 | SQL 매퍼, XML 기반 쿼리 관리 |
| PostgreSQL | 16 | 관계형 데이터베이스 |
| Gradle | 8.7 | 빌드 도구 |
| log4jdbc | 1.16 | SQL 로깅 및 디버깅 |
| Lombok | - | 보일러플레이트 코드 최소화 |

### Frontend
| 기술 | 용도 |
|------|------|
| Thymeleaf | 서버사이드 템플릿 엔진 |
| Vanilla JavaScript | 클라이언트 인터랙션 |
| CSS3 | 반응형 디자인, 애니메이션 |

### Infrastructure
| 기술 | 용도 |
|------|------|
| GitLab | 소스 코드 관리 (Public/Private 레포 분리) |
| 환경변수 분리 | DB 인증정보 `${DB_PASSWORD}` 방식으로 보안 처리 |

---

## 3. 아키텍처

```
┌─────────────────────────────────────────────────┐
│                   Client (Browser)               │
│              PC / Mobile 반응형 지원              │
└──────────────────────┬──────────────────────────┘
                       │ HTTP Request
┌──────────────────────▼──────────────────────────┐
│              Spring Boot Application             │
│                                                  │
│  ┌──────────────┐  ┌─────────────────────────┐  │
│  │  Controller   │  │  Thymeleaf Templates    │  │
│  │  (MVC)       │──│  index.html             │  │
│  └──────┬───────┘  │  fragments/header.html  │  │
│         │          │  fragments/footer.html  │  │
│  ┌──────▼───────┐  └─────────────────────────┘  │
│  │   Service    │                                │
│  │   Layer      │                                │
│  └──────┬───────┘                                │
│         │                                        │
│  ┌──────▼───────┐  ┌─────────────────────────┐  │
│  │  MyBatis     │──│  Mapper XML             │  │
│  │  Mapper I/F  │  │  (ProjectMapper.xml 등) │  │
│  └──────┬───────┘  └─────────────────────────┘  │
└─────────┼────────────────────────────────────────┘
          │ JDBC
┌─────────▼────────────────────────────────────────┐
│              PostgreSQL 16                        │
│  projects / skills / experiences 테이블           │
│  (schema.sql + data.sql 자동 초기화)              │
└──────────────────────────────────────────────────┘
```

### 프로젝트 구조
```
src/main/
├── java/com/portfolio/
│   ├── config/          # DatabaseConfig, WebConfig
│   ├── controller/      # MainController (MVC 진입점)
│   ├── mapper/          # MyBatis 매퍼 인터페이스 (3개)
│   ├── model/           # 도메인 모델 - Project, Skill, Experience
│   └── service/         # PortfolioService (비즈니스 로직)
└── resources/
    ├── mapper/          # MyBatis XML 매퍼 (3개)
    ├── static/          # CSS, JavaScript
    ├── templates/       # Thymeleaf 템플릿
    ├── schema.sql       # DDL - 테이블 생성
    └── data.sql         # DML - 이력서 기반 초기 데이터
```

---

## 4. 주요 기술 의사결정

프로젝트 진행 중 내린 기술 의사결정을 문서화했습니다. 각 결정에는 대안 비교가 포함되어 있습니다.

### D-001: 프로젝트 상세정보 테이블 설계
- 결정: projects 테이블에 컬럼 확장 (별도 테이블 생성 X)
- 이유: 1:1 관계이므로 JOIN 불필요, 단일 쿼리로 조회 가능
- 대안: project_details 별도 테이블 분리 → 불필요한 복잡성 증가

### D-002: 리스트 데이터 저장 방식
- 결정: 파이프(`|`) 구분자 TEXT 컬럼 저장
- 이유: JavaScript split 파싱 간편, 추가 파싱 라이브러리 불필요
- 대안: JSON 컬럼 → PostgreSQL JSON 함수 의존성 증가 / 별도 테이블 → 오버 엔지니어링

### D-008: DB 인증정보 보안 처리
- 결정: 환경변수 `${DB_PASSWORD}` 방식으로 분리
- 이유: 하드코딩 시 Git 이력에 영구 노출 위험
- 대안: Spring Vault, Jasypt 암호화 → 포트폴리오 규모에 과도

### D-009: 저장소 보안 전략
- 결정: Public/Private 2개 레포 분리
- 이유: GitLab은 파일별 접근제어 불가, 단일 레포는 전체 공개/비공개만 가능
- 대안: Git submodule → 관리 복잡 / monorepo + CI 기반 선택적 배포 → 과도

---

## 5. AI Agent 활용 개발 프로세스

### 개발 방법론
이 프로젝트는 AI Agent(Claude Code)와의 협업으로 구축되었으며, 개발자가 주도적으로 아래 역할을 수행했습니다:

```
[개발자 역할]                        [AI Agent 역할]
요구사항 정의 & 우선순위 결정    →    코드 생성 & 구현
기술 의사결정 (9건)             →    대안 제시 & 분석
코드 리뷰 & 검증               →    버그 수정 & 리팩토링
UX 피드백 & 개선 방향 지시       →    UI/기능 반영
보안 & 배포 전략 수립            →    설정 파일 분리 구현
```

### 이터레이션 진행 과정 (21회)
| 단계 | 프롬프트 | 내용 |
|------|---------|------|
| 초기 분석 | P-001~005 | 기존 템플릿 실행, 5가지 이슈 식별 및 수정 |
| 데이터 구축 | P-006 | 경력기술서(.docx) 파싱 → DB 데이터 반영 |
| 기능 확장 | P-007~008 | 프로젝트 상세 슬라이드, PC/Mobile 전환 |
| UX 개선 | P-009~011 | 모바일 최적화, 아코디언, 팝업, 연동 |
| 품질 관리 | P-012~014 | 작업 요약, 문서화 체계 구축 |
| 마무리 | P-015~018 | UI 다듬기, 데이터 보정, 보안 분리 |
| 포트폴리오 | P-019 | 포트폴리오 첨부용 문서 생성 |
| 데이터 갱신 | P-020~021 | 이력서(PDF) 기반 전체 데이터 업데이트 |

### 문서화 체계
모든 작업 과정이 아래 문서로 추적 가능합니다:
- `docs/prompt-log.md` - 프롬프트 & 의사결정 기록 (21건)
- `docs/changelog.md` - 버전별 변경 이력 (v0.1 ~ v1.1)
- `docs/error-log.md` - 에러 발생 및 해결 기록
- `docs/learning-log.md` - 학습 내용 기록

---

## 6. 구현 기능 목록

### Backend
- [x] Spring Boot MVC 기반 서버 사이드 렌더링
- [x] MyBatis XML 매퍼를 활용한 DB 조회 (3개 도메인)
- [x] 경력/스킬/프로젝트 데이터 모델링 및 DDL/DML 설계
- [x] 환경별 설정 분리 (`application.yml` / `application-local.yml`)
- [x] SQL 초기화 자동 실행 (schema.sql → data.sql)
- [x] log4jdbc 기반 SQL 로깅

### Frontend
- [x] 반응형 디자인 (PC / Mobile)
- [x] 프로젝트 카드 클릭 → 우측 슬라이드 패널 상세보기
- [x] 모바일 Skills 카테고리별 아코디언
- [x] 모바일 프로젝트 중앙 팝업 (80vh)
- [x] Experience → Project 연동 바로가기
- [x] PC ↔ Mobile 뷰 전환 (viewport reload)
- [x] 자동 숨김 TOP 버튼 (스크롤 감지)

### DevOps / 보안
- [x] GitLab Public/Private 레포 분리 전략
- [x] DB 인증정보 환경변수 분리
- [x] `.gitignore`를 통한 빌드 산출물 및 보안 파일 제외

---

## 7. DB 스키마

```sql
-- 프로젝트 (이력서 기반 6건)
CREATE TABLE projects (
    id          BIGSERIAL PRIMARY KEY,
    title       VARCHAR(200) NOT NULL,
    description TEXT,
    tech_stack  VARCHAR(500),
    period      VARCHAR(100),
    role        VARCHAR(200),
    tasks       TEXT,           -- 파이프(|) 구분자 리스트
    achievements TEXT,
    improvements TEXT,
    sort_order  INTEGER DEFAULT 0
);

-- 기술 스택 (4개 카테고리, 25개 항목)
CREATE TABLE skills (
    id          BIGSERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    category    VARCHAR(50),   -- Backend, Frontend, Database, DevOps
    proficiency INTEGER DEFAULT 0,
    sort_order  INTEGER DEFAULT 0
);

-- 경력 및 학력 (업무 6건 + 학력/자격증 2건)
CREATE TABLE experiences (
    id          BIGSERIAL PRIMARY KEY,
    company     VARCHAR(200) NOT NULL,
    position    VARCHAR(200),
    description TEXT,
    start_date  VARCHAR(20),
    end_date    VARCHAR(20),
    type        VARCHAR(50),   -- work / education
    sort_order  INTEGER DEFAULT 0
);
```

---

## 8. 이 프로젝트가 보여주는 역량

### 백엔드 개발 역량
- Spring Boot 기반 웹 애플리케이션 설계 및 구현
- MyBatis를 활용한 DB 연동 및 SQL 관리
- 데이터 모델링: 이력서 데이터를 정규화된 테이블 구조로 설계
- 보안 설정: 환경변수 분리, 저장소 접근 제어

### AI 도구 활용 역량
- AI를 "도구"로 활용하여 풀스택 웹 애플리케이션을 완성
- 단순 코드 생성이 아닌, 요구사항 → 의사결정 → 검증 → 피드백 사이클을 직접 주도
- 9건의 기술 의사결정을 대안 비교와 함께 문서화
- 21회의 프롬프트 이터레이션을 통한 점진적 개선 (Agile-like)

### 문서화 및 프로세스 관리
- 작업 전 과정을 추적 가능한 4종의 로그 문서 운영
- 버전별 변경 이력 관리 (v0.1 ~ v1.1)

---

## 9. 실행 방법

### 사전 요구사항
- Java 17+
- PostgreSQL 16 (database: `portfolio`)

### 실행
```bash
# DB 환경변수 설정
export DB_USERNAME=postgres
export DB_PASSWORD=your_password

# 빌드 및 실행
./gradlew bootRun
```

실행 후 http://localhost:8080 접속

---

## 10. 경력 요약 (참고)

| 기간 | 프로젝트 | 역할 |
|------|---------|------|
| 2025.09 ~ 2026.02 | 터치고용앱 신규보상서비스 개발 | 모바일 웹 개발, REST API 63개 연동 |
| 2025.02 ~ 2025.08 | 산재보상시스템 보험급여 파트 전환 | 화면 51개 전환, 쿼리 최적화 (5분→33초) |
| 2024.09 ~ 2025.01 | 산재보상시스템 공통 업무 전환 | AA, REST API 아키텍처, 전환 오류 0건 |
| 2024.01 ~ 2024.02 | 터치고용앱 본인부담치료비 개발 | 모바일 웹 신규 개발 |
| 2023.07 ~ 2023.12 | 노동보험시스템 고도화 및 RPA 연계 | API 개발, RPA 배치 오류율 0% |
| 2023.02 ~ 2023.06 | 산재보험 전속성폐지 고도화 | 화면 33개 및 DB 설계 |

주요 기술: Java, Spring(전자정부프레임워크), MyBatis, REST API, OracleDB, TiberoDB, PostgreSQL
