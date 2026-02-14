-- Clear existing data
TRUNCATE TABLE projects, skills, experiences RESTART IDENTITY;

-- Projects
INSERT INTO projects (title, description, tech_stack, image_url, github_url, demo_url, sort_order, period, role, tasks, achievements, improvements) VALUES
('산재보상시스템 구축 및 고도화',
 '근로복지공단의 산재보상 업무 전반을 처리하는 차세대 시스템을 구축하고, 레거시 시스템에서 신규 시스템으로의 전환(Migration)을 수행하는 대규모 사업',
 'Java, 전자정부프레임워크, Websquare, XML, TiberoDB, REST API', '', '', '', 1,
 '2024.07 ~ 진행중 (12개월 이상)', '개발자 (공통 업무 설계, API 개발 및 레거시 전환 담당)',
 '시스템 공통 업무 영역 설계 및 공통 API 개발 (코드 관리, 권한, 로깅 등)|레거시 시스템(기존 산재보상시스템)에서 신규 시스템으로의 데이터 및 기능 전환(Migration) 수행|Websquare 기반 XML 화면 개발 및 백엔드 API 연동|TiberoDB 환경에서의 쿼리 최적화 및 데이터 마이그레이션 스크립트 작성|시스템 통합 테스트(SIT) 및 사용자 수용 테스트(UAT) 참여',
 '공통 업무 모듈의 표준화를 통해 개발팀 전체의 개발 일관성 확보 및 중복 개발 방지|공통 서비스(15개) 및 화면(7개) 개발로 약 200개 업무 화면에 연계|보험급여(51개), 본부감사(33개) 레거시 시스템 전환|TiberoDB 환경 적응 및 쿼리 최적화를 통해 주요 조회 화면의 응답 속도 개선',
 '대규모 프로젝트 특성상 다수의 개발자가 동시에 작업하는 환경에서 코드 충돌이 빈번했으며, 코드 리뷰 프로세스와 브랜치 전략의 중요성을 체감함'),

('근로복지공단 터치고용앱 서비스 개발',
 '근로복지공단 보상업무 관련 5종의 모바일 서비스를 신규 개발하고, 기존 터치고용앱 기능을 고도화하는 사업',
 'Java, 전자정부프레임워크, JSP, JavaScript, OracleDB, REST API', '', '', '', 2,
 '2025.09 ~ 2026.02 (6개월)', '개발자 (모바일 웹 신규 개발 및 고도화 담당)',
 '보상업무 관련 5종 모바일 신청 화면 신규 개발|각 급여 유형별 신청 프로세스 설계 및 입력 유효성 검증 로직 구현|첨부파일 업로드 및 전자서명 연동 기능 개발|기존 터치고용앱의 UI/UX 개선 및 성능 최적화|신규 RestTemplate 방식의 RESTful API 연계서비스 13개 신규 개발 및 연계서비스 58개 연동 구축',
 '보상업무 5종의 모바일 신청 기능 구현으로 민원인 편의성 대폭 향상|기존 서면 접수 대비 처리 절차 간소화에 기여하여 업무 처리 효율 향상',
 'EAI 연계 서비스 및 RestTemplate 방식의 RESTful API 연계 서비스 구축이 지연되어 테스트 일정이 지연되었음. 일정 계획 수립에 대한 더 정밀한 분석이 필요함'),

('노동보험시스템 고도화 및 RPA 연계',
 '근로복지공단 의료기관 연계 API 개발과 심사평가위원회 RPA 자료 연계를 통해 업무 자동화 및 시스템 고도화를 수행하는 사업',
 'Java, 전자정부프레임워크, MyBatis, OracleDB, REST API', '', '', '', 3,
 '2023.07 ~ 2023.12 (6개월)', '개발자 (API 개발 및 화면 개발 담당)',
 '의료기관 연계 REST API 설계 및 개발 (의료기관 정보, 재해자 정보, 재해자 MRI/CT 등 영상 정보)|심사평가위원회 RPA 자료 수신 및 연계 처리 화면 개발|RPA 연계 데이터의 유효성 검증 로직 구현 및 오류 데이터 재처리 프로세스 설계|기존 레거시 코드 리팩토링 및 공통 모듈화를 통한 유지보수성 개선',
 '의료기관 연계 API 구축으로 수작업 기반의 데이터 전송 업무를 자동화하여 담당자 업무 효율 향상|RPA 연계 구축을 통해 심사평가 관련 자료 처리 시간 단축 및 수기 오류 발생률 감소|공통 모듈화를 통해 유사 기능 개발 시 코드 재사용률을 높이고 개발 생산성 향상',
 'RPA 연계 시 외부 시스템 장애로 인한 데이터 누락 케이스를 초기에 충분히 고려하지 못했으며, 향후 유사 프로젝트에서는 장애 시나리오에 대한 예외 처리 설계를 선행할 필요가 있음'),

('노동보험시스템 산재보험 전속성폐지',
 '특수형태근로자(퀵서비스, 대리운전 등) 유형에 대한 산재보험 전속성 폐지에 따른 산재신청 및 처리 기능을 신규 구현하는 사업',
 'Java, 전자정부프레임워크, MyBatis, XML, OracleDB', '', '', '', 4,
 '2023.02 ~ 2023.06 (5개월)', '개발자 (SI, 설계 및 개발 담당)',
 '특수형태근로자 산재신청 화면 설계 및 개발 (약 30개 화면)|산재보험 전속성 폐지에 따른 업무 로직 변경 및 신규 프로세스 구현|관련 테이블 설계 및 데이터 정합성 검증 쿼리 작성|요구사항 정의서, 화면설계서 작성 및 현업 담당자와의 요구사항 협의',
 '전속성 폐지 관련 산재신청 프로세스를 기한 내 정상 오픈하여 법 개정 시행일에 맞춰 서비스 제공|운영 배포 이후 데이터 오류 0건|현업 담당자와의 반복적인 요구사항 협의를 통해 재작업률을 최소화하고, 설계 변경 요청 건수 감소',
 '초기 요구사항이 불명확한 상태에서 개발을 시작한 부분이 있었으며, 향후에는 요구사항 확정 단계에서 프로토타입을 먼저 제시하여 커뮤니케이션 비용을 줄일 필요가 있음'),

('근로복지공단 터치고용앱 서비스 개발',
 '근로복지공단 모바일 앱(터치고용)에서 본인부담치료비 청구 기능을 신규 개발하고 기존 서비스를 고도화하는 사업',
 'Java, 전자정부프레임워크, JSP, JavaScript, OracleDB', '', '', '', 5,
 '2023.12 ~ 2024.01 (2개월)', '개발자 (모바일 웹 개발 담당)',
 '본인부담치료비 청구 신규 화면 설계 및 개발 (다이나믹 웹 기반)|사용자 편의성을 고려한 UI/UX 개선 및 입력 유효성 검증 로직 구현|기존 터치고용앱 서비스의 오류 수정 및 기능 고도화',
 '본인부담치료비 청구 기능을 예정일 내 정상 오픈하여 모바일 민원 접수 채널 확대에 기여|기존 대면/서면과 PC 중심이었던 치료비 청구 프로세스를 모바일로 전환하여 이용자 접근성 향상',
 '짧은 개발 기간(2개월) 내 신규 기능과 고도화를 동시에 진행하면서 일정 관리의 중요성을 체감했으며, 향후에는 작업 우선순위를 보다 명확히 설정할 필요가 있음');

-- Skills - Backend
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('Java', 'Backend', 90, 'fab fa-java', 1),
('전자정부프레임워크', 'Backend', 90, 'fas fa-landmark', 2),
('MyBatis', 'Backend', 85, 'fas fa-database', 3),
('REST API', 'Backend', 85, 'fas fa-plug', 4),
('JSP', 'Backend', 80, 'fas fa-file-code', 5);

-- Skills - Frontend
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('JavaScript', 'Frontend', 80, 'fab fa-js-square', 6),
('JSP/HTML', 'Frontend', 85, 'fab fa-html5', 7),
('Websquare', 'Frontend', 75, 'fas fa-th-large', 8),
('XML', 'Frontend', 80, 'fas fa-code', 9);

-- Skills - Database
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('OracleDB', 'Database', 85, 'fas fa-database', 10),
('TiberoDB', 'Database', 75, 'fas fa-database', 11),
('SQL 최적화', 'Database', 80, 'fas fa-tachometer-alt', 12);

-- Skills - DevOps/Tools
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('SVN', 'DevOps', 85, 'fas fa-code-branch', 13),
('Git', 'DevOps', 75, 'fab fa-git-alt', 14);

-- Experiences - Work
INSERT INTO experiences (company, position, description, start_date, end_date, type, sort_order) VALUES
('근로복지공단', '개발자 (산재보상시스템 구축 및 고도화)', '공통 업무 영역 설계 및 공통 API 개발. 레거시 시스템에서 신규 시스템으로의 데이터 및 기능 전환(Migration) 수행. Websquare 기반 화면 개발 및 백엔드 API 연동.', '2024-07', '진행중', 'work', 1),
('근로복지공단', '개발자 (근로복지공단 터치고용앱 서비스 개발)', '보상업무 관련 5종 모바일 신청 화면 신규 개발. RestTemplate 방식 RESTful API 연계서비스 13개 신규 개발 및 58개 연동 구축.', '2025-09', '2026-02', 'work', 2),
('근로복지공단', '개발자 (노동보험시스템 고도화 및 RPA 연계)', '의료기관 연계 REST API 설계 및 개발. 심사평가위원회 RPA 자료 수신 및 연계 처리. 레거시 코드 리팩토링 및 공통 모듈화.', '2023-07', '2023-12', 'work', 3),
('근로복지공단', '개발자 (산재보험 전속성폐지)', '특수형태근로자 산재신청 화면 설계 및 개발(약 30개 화면). 테이블 설계 및 데이터 정합성 검증. 운영 배포 후 데이터 오류 0건.', '2023-02', '2023-06', 'work', 4),
('근로복지공단', '개발자 (근로복지공단 터치고용앱 서비스 개발)', '본인부담치료비 청구 신규 화면 설계 및 개발. 기존 터치고용앱 서비스 오류 수정 및 기능 고도화.', '2023-12', '2024-01', 'work', 5);
