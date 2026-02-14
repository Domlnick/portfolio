DROP TABLE IF EXISTS projects;
CREATE TABLE IF NOT EXISTS projects (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    tech_stack VARCHAR(500),
    image_url VARCHAR(500),
    github_url VARCHAR(500),
    demo_url VARCHAR(500),
    sort_order INTEGER DEFAULT 0,
    period VARCHAR(100),
    role VARCHAR(200),
    tasks TEXT,
    achievements TEXT,
    improvements TEXT
);

CREATE TABLE IF NOT EXISTS skills (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    proficiency INTEGER DEFAULT 0,
    icon_class VARCHAR(100),
    sort_order INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS experiences (
    id BIGSERIAL PRIMARY KEY,
    company VARCHAR(200) NOT NULL,
    position VARCHAR(200),
    description TEXT,
    start_date VARCHAR(20),
    end_date VARCHAR(20),
    type VARCHAR(50),
    sort_order INTEGER DEFAULT 0
);
