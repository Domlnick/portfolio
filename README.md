# Portfolio Website

백엔드 개발자 이동규의 포트폴리오 웹사이트입니다.

## Tech Stack
- **Backend**: Java 17, Spring Boot 3.2.5, MyBatis
- **Frontend**: Thymeleaf, CSS3, Vanilla JavaScript
- **Database**: PostgreSQL 16
- **Build**: Gradle 8.7

## Features
- 반응형 디자인 (PC / Mobile)
- 프로젝트 상세 슬라이드 패널
- 모바일 Skills 아코디언
- Experience → Project 연동
- PC ↔ Mobile 뷰 전환

## Getting Started

### Prerequisites
- Java 17+
- PostgreSQL 16 (database: `portfolio`)

### Run
```bash
# DB 환경변수 설정
export DB_USERNAME=postgres
export DB_PASSWORD=your_password

# 실행
./gradlew bootRun
```

또는 `src/main/resources/application-local.yml` 파일을 생성하여 로컬 DB 설정:
```yaml
spring:
  datasource:
    username: postgres
    password: your_password
```

실행 후 http://localhost:8080 접속

## Project Structure
```
src/main/
├── java/com/portfolio/
│   ├── config/          # DB, Web 설정
│   ├── controller/      # 메인 컨트롤러
│   ├── mapper/          # MyBatis 매퍼 인터페이스
│   ├── model/           # 도메인 모델
│   └── service/         # 비즈니스 로직
└── resources/
    ├── mapper/          # MyBatis XML 매퍼
    ├── static/          # CSS, JS
    ├── templates/       # Thymeleaf 템플릿
    ├── schema.sql       # 테이블 생성
    └── data.sql         # 초기 데이터
```
