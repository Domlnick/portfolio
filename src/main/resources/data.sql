-- Clear existing data
TRUNCATE TABLE projects, skills, experiences RESTART IDENTITY;

-- Projects (6건, 이력서 기준 시간순)
INSERT INTO projects (title, description, tech_stack, image_url, github_url, demo_url, sort_order, period, role, tasks, achievements, improvements) VALUES
('근로복지공단 노동보험시스템 산재보험 전속성폐지 고도화',
 '특수형태근로자(퀵서비스, 대리운전 등) 유형에 대한 산재보험 전속성 폐지에 따른 산재신청 및 처리 기능을 신규 구현하는 사업',
 'Java, 전자정부프레임워크, BizActor, OrangeDB', '', '', '', 1,
 '2023.02 ~ 2023.06 (5개월)', '개발자 (SI, 설계 및 개발 담당)',
 '특수형태근로자 산재신청 화면 33개 및 DB 설계|요구사항 정의서, 화면설계서 작성 및 현업 담당자와의 요구사항 협의',
 '전속성폐지에 따른 특수형태근로자 유형 산재신청 및 처리 기능 신규 구축 완료|운영 배포 이후 데이터 오류 0건',
 '초기 요구사항이 불명확한 상태에서 개발을 시작한 부분이 있었으며, 향후에는 요구사항 확정 단계에서 프로토타입을 먼저 제시하여 커뮤니케이션 비용을 줄일 필요가 있음'),

('근로복지공단 노동보험시스템 고도화 및 RPA 연계 개발',
 '근로복지공단 의료기관 연계 API 개발과 심사평가위원회 RPA 자료 연계를 통해 업무 자동화 및 시스템 고도화를 수행하는 사업',
 'Java, 전자정부프레임워크, OrangeDB, REST API', '', '', '', 2,
 '2023.07 ~ 2023.12 (6개월)', '개발자 (API 개발 및 화면 개발 담당)',
 '의료기관 연계 REST API 설계 및 개발 (의료기관 정보, 재해자 정보, 재해자 MRI/CT 등 영상 정보)|심사평가위원회 RPA 자료 수신 및 연계 처리 화면 3개 신규 개발|수신 RPA 연계 데이터 월 1회 배치 설계 및 구축',
 'RPA 연계 데이터 오류율 0% 달성|의료기관 연계 API 구축으로 수작업 기반의 데이터 전송 업무를 자동화하여 담당자 업무 효율 향상',
 'RPA 연계 시 외부 시스템 장애로 인한 데이터 누락 케이스를 초기에 충분히 고려하지 못했으며, 향후 유사 프로젝트에서는 장애 시나리오에 대한 예외 처리 설계를 선행할 필요가 있음'),

('근로복지공단 터치고용앱 신규서비스 개발',
 '근로복지공단 모바일 앱(터치고용)에서 본인부담치료비 청구 기능을 신규 개발하고 기존 서비스를 고도화하는 사업',
 'Java, 전자정부프레임워크, JSP, JavaScript, OracleDB, SVN', '', '', '', 3,
 '2024.01 ~ 2024.02 (2개월)', '개발자 (모바일 웹 개발 담당)',
 '본인부담치료비 청구 신규 화면 설계 및 개발 (다이나믹 웹 기반)|사용자 편의성을 고려한 UI/UX 개선 및 입력 유효성 검증 로직 구현|기존 터치고용앱 서비스의 오류 수정 및 기능 고도화',
 '기존 대면 중심업무였던 본인부담치료비 청구 프로세스를 모바일에서 구현하여 이용자 접근성 향상',
 '짧은 개발 기간(2개월) 내 신규 기능과 고도화를 동시에 진행하면서 일정 관리의 중요성을 체감했으며, 향후에는 작업 우선순위를 보다 명확히 설정할 필요가 있음'),

('근로복지공단 산재보상시스템 공통 업무 레거시 시스템 전환',
 '근로복지공단 산재보상 차세대 시스템의 공통 업무 영역 설계 및 AA 업무를 수행하고, 레거시 시스템에서 신규 시스템으로의 전환을 수행하는 사업',
 'Java, 전자정부프레임워크, Websquare, TiberoDB, REST API', '', '', '', 4,
 '2024.09 ~ 2025.01 (5개월)', 'AA (공통 업무 설계, API 아키텍처, 레거시 전환 담당)',
 'REST API 구축 및 예외처리 로직 설계 및 구현, REST API 개발자 대상 가이드 작성 및 샘플 제공|공통 파일 업로드/다운로드 컴포넌트 개발 등 AA 업무 수행|재해근로자 정보 처리 공통 서비스 및 JS 신규 개발|공통 업무 화면 22개 레거시 시스템 전환',
 '공통 업무 레거시 시스템 전환과 연관된 업무 화면 약 200개에서 전환 오류율 0건 달성|공통 업무 모듈의 표준화를 통해 개발팀 전체의 개발 일관성 확보 및 중복 개발 방지',
 '대규모 프로젝트 특성상 다수의 개발자가 동시에 작업하는 환경에서 코드 충돌이 빈번했으며, 코드 리뷰 프로세스와 브랜치 전략의 중요성을 체감함'),

('근로복지공단 산재보상시스템 보험급여 파트 레거시 시스템 전환',
 '근로복지공단 산재보상 차세대 시스템의 보험급여 파트 업무화면을 레거시 시스템에서 신규 시스템으로 전환하고, DB 쿼리 최적화를 수행하는 사업',
 'Java, 전자정부프레임워크, Websquare, XML, TiberoDB, SVN, REST API', '', '', '', 5,
 '2025.02 ~ 2025.08 (7개월)', '개발자 (보험급여 파트 레거시 전환 담당)',
 '근로복지공단 보험급여 파트 업무화면 51개 레거시 시스템 전환 및 전환 오류율 5% 미만 달성|OrangeDB에서 TiberoDB 처리 로직 쿼리 전환 및 쿼리 최적화',
 'OrangeDB에서 TiberoDB 쿼리 전환 및 최적화로 업무 개선 (최대 5분 이상 소요 → 33초로 단축)|51개 화면의 대규모 전환을 안정적으로 마무리',
 '문법만 바꾸면 될 줄 알았으나 DB 엔진 자체가 달라지면서 기존 시스템의 속도 문제와 테이블 통합 등 전반적인 쿼리 개선이 함께 필요했음. 쿼리 단위가 아닌 전체 업무 처리 흐름을 따라가는 접근 방식이 효과적이었음'),

('근로복지공단 터치고용앱 신규보상서비스 개발',
 '근로복지공단 보상업무 관련 5종의 모바일 서비스를 신규 개발하고, 기존 터치고용앱 기능을 고도화하는 사업',
 'Java, 전자정부프레임워크, JSP, JavaScript, OracleDB, SVN, REST API', '', '', '', 6,
 '2025.09 ~ 2026.02 (6개월)', '개발자 (모바일 웹 신규 개발 및 고도화 담당)',
 '보상업무 관련 5종 모바일 신청 화면 UI/UX 설계 및 구현|업무별 신청 프로세스 설계 및 입력 유효성 검증 로직 구현|신규 RestTemplate 방식의 REST API를 통한 근로복지공단 산재보상시스템 연계서비스 63개 연동 구축',
 '기존 대면 중심업무였던 보상관련 5종 청구 프로세스를 모바일에서 구현하여 이용자 접근성 향상',
 'EAI 연계 서비스 및 RestTemplate 방식의 RESTful API 연계 서비스 구축이 지연되어 테스트 일정이 지연되었음. 일정 계획 수립에 대한 더 정밀한 분석이 필요함');

-- Skills - Backend
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('Java', 'Backend', 90, 'fab fa-java', 1),
('Spring Framework', 'Backend', 85, 'fas fa-leaf', 2),
('Spring Boot', 'Backend', 80, 'fas fa-bolt', 3),
('전자정부프레임워크', 'Backend', 90, 'fas fa-landmark', 4),
('MyBatis', 'Backend', 85, 'fas fa-database', 5),
('REST API', 'Backend', 85, 'fas fa-plug', 6),
('JSP', 'Backend', 80, 'fas fa-file-code', 7),
('Python', 'Backend', 60, 'fab fa-python', 8);

-- Skills - Frontend
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('JavaScript', 'Frontend', 80, 'fab fa-js-square', 9),
('React', 'Frontend', 55, 'fab fa-react', 10),
('React Native', 'Frontend', 50, 'fab fa-react', 11),
('JSP/HTML', 'Frontend', 85, 'fab fa-html5', 12),
('Websquare', 'Frontend', 75, 'fas fa-th-large', 13),
('XML', 'Frontend', 80, 'fas fa-code', 14);

-- Skills - Database
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('OracleDB', 'Database', 85, 'fas fa-database', 15),
('TiberoDB', 'Database', 75, 'fas fa-database', 16),
('PostgreSQL', 'Database', 65, 'fas fa-database', 17),
('MySQL', 'Database', 60, 'fas fa-database', 18),
('SQL', 'Database', 85, 'fas fa-search', 19);

-- Skills - DevOps/Tools
INSERT INTO skills (name, category, proficiency, icon_class, sort_order) VALUES
('SVN', 'DevOps', 85, 'fas fa-code-branch', 20),
('Git/GitLab', 'DevOps', 75, 'fab fa-git-alt', 21),
('Jenkins', 'DevOps', 55, 'fas fa-cogs', 22),
('AWS', 'DevOps', 50, 'fab fa-aws', 23),
('AI 도구 활용', 'DevOps', 75, 'fas fa-robot', 24),
('RPA', 'DevOps', 70, 'fas fa-sync-alt', 25);

-- Experiences - Work (6건, 이력서 기준)
INSERT INTO experiences (company, position, description, start_date, end_date, type, sort_order) VALUES
('㈜한국이디에스', '개발자 (터치고용앱 신규보상서비스 개발)', '보상업무 관련 5종 모바일 신청 화면 UI/UX 설계 및 구현. RestTemplate 방식 REST API를 통한 산재보상시스템 연계서비스 63개 연동 구축.', '2025-09', '2026-02', 'work', 1),
('㈜한국이디에스', '개발자 (산재보상시스템 보험급여 파트 전환)', '보험급여 파트 업무화면 51개 레거시 시스템 전환. OrangeDB→TiberoDB 쿼리 전환 및 최적화 (5분→33초 단축).', '2025-02', '2025-08', 'work', 2),
('㈜한국이디에스', 'AA (산재보상시스템 공통 업무 전환)', 'REST API 아키텍처 설계 및 공통 예외처리 구현. 공통 파일 업로드/다운로드 컴포넌트 개발. 공통 화면 22개 전환, 연관 200개 화면 전환 오류 0건.', '2024-09', '2025-01', 'work', 3),
('㈜한국이디에스', '개발자 (터치고용앱 본인부담치료비 개발)', '본인부담치료비 청구 신규 화면 설계 및 개발. 기존 터치고용앱 오류 수정 및 고도화.', '2024-01', '2024-02', 'work', 4),
('㈜한국이디에스', '개발자 (노동보험시스템 고도화 및 RPA 연계)', '의료기관 연계 REST API 설계 및 개발. 심사평가위원회 RPA 자료 수신 화면 3개 신규 개발. 배치 오류율 0% 달성.', '2023-07', '2023-12', 'work', 5),
('㈜한국이디에스', '개발자 (산재보험 전속성폐지)', '특수형태근로자 산재신청 화면 33개 및 DB 설계. 요구사항 정의서, 화면설계서 작성 및 현업 협의.', '2023-02', '2023-06', 'work', 6);

-- Experiences - Education & Certification
INSERT INTO experiences (company, position, description, start_date, end_date, type, sort_order) VALUES
('정보처리기사', '최종합격 (한국산업인력공단)', '국가공인 정보처리기사 자격증 취득', '2024-06', '2024-06', 'education', 7),
('신라대학교 (4년제)', '신소재공학과 졸업', '학점 3.66 / 4.5', '2013-03', '2020-02', 'education', 8);
