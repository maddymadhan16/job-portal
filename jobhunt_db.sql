-- ============================================================
--  JobHunt Online Job Portal — Database
--  Developer: Madhankumar M
--  Database: MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS jobhunt_db;
USE jobhunt_db;

-- ============================================================
-- TABLE 1: users
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
  id         INT PRIMARY KEY AUTO_INCREMENT,
  name       VARCHAR(100)  NOT NULL,
  email      VARCHAR(100)  UNIQUE NOT NULL,
  phone      VARCHAR(15),
  password   VARCHAR(255)  NOT NULL,
  created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE 2: jobs
-- ============================================================
CREATE TABLE IF NOT EXISTS jobs (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  title       VARCHAR(200)  NOT NULL,
  company     VARCHAR(100)  NOT NULL,
  location    VARCHAR(100),
  category    VARCHAR(50),
  type        ENUM('Full-Time', 'Part-Time', 'Internship', 'Remote') NOT NULL,
  experience  VARCHAR(50),
  salary      VARCHAR(50),
  description TEXT,
  skills      VARCHAR(255),
  posted_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE 3: applications
-- ============================================================
CREATE TABLE IF NOT EXISTS applications (
  id         INT PRIMARY KEY AUTO_INCREMENT,
  user_id    INT NOT NULL,
  job_id     INT NOT NULL,
  status     ENUM('Pending', 'Reviewed', 'Accepted', 'Rejected') DEFAULT 'Pending',
  applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (job_id)  REFERENCES jobs(id)  ON DELETE CASCADE,
  UNIQUE KEY unique_application (user_id, job_id)
);

-- ============================================================
-- SAMPLE DATA: users (password shown as plain text for demo)
-- ============================================================
INSERT INTO users (name, email, phone, password) VALUES
('Madhankumar M',  'madhankumar0948@gmail.com', '7339680948', 'madhan@123'),
('Priya S',        'priya.s@gmail.com',          '9876543210', 'priya@123'),
('Arjun R',        'arjun.r@gmail.com',           '8765432109', 'arjun@123'),
('Divya K',        'divya.k@gmail.com',            '7654321098', 'divya@123'),
('Rahul M',        'rahul.m@gmail.com',            '6543210987', 'rahul@123');

-- ============================================================
-- SAMPLE DATA: jobs
-- ============================================================
INSERT INTO jobs (title, company, location, category, type, experience, salary, description, skills) VALUES
('Frontend Developer',       'TechCorp India',  'Chennai, TN',    'Technology', 'Full-Time',  'Fresher',   '₹3-5 LPA',       'Build responsive web interfaces using React and modern CSS. Work with REST APIs and collaborate with backend teams.',                  'HTML, CSS, JavaScript, React'),
('Full Stack Developer',     'Infosys',         'Bangalore, KA',  'Technology', 'Full-Time',  '1-3 years', '₹5-8 LPA',       'Develop and maintain full-stack applications using Java Spring Boot and React. Design RESTful APIs.',                               'Java, Spring Boot, React, MySQL'),
('Java Developer Intern',    'Wipro',           'Hyderabad, TS',  'Technology', 'Internship', 'Fresher',   '₹15,000/month',  '6-month internship working on enterprise Java applications. Learn agile development practices.',                                   'Java, SQL, Spring, Git'),
('UI/UX Designer',           'Zomato',          'Remote',         'Design',     'Remote',     '1-3 years', '₹4-6 LPA',       'Design user interfaces for our mobile and web platforms. Conduct user research and create wireframes.',                           'Figma, Adobe XD, Prototyping, CSS'),
('Data Analyst',             'HDFC Bank',       'Mumbai, MH',     'Finance',    'Full-Time',  '1-3 years', '₹6-9 LPA',       'Analyze financial data and generate insights. Build dashboards and automated reports.',                                          'SQL, Python, Excel, Tableau'),
('Digital Marketing Exec',   'Flipkart',        'Bangalore, KA',  'Marketing',  'Full-Time',  'Fresher',   '₹3-4 LPA',       'Plan and execute digital marketing campaigns. Manage social media channels and track performance.',                               'SEO, Google Ads, Social Media, Analytics'),
('React Developer',          'Freshworks',      'Chennai, TN',    'Technology', 'Full-Time',  '1-3 years', '₹7-10 LPA',      'Build and maintain React-based SaaS applications. Work with cross-functional teams in an agile environment.',                     'React, JavaScript, Redux, REST API'),
('Business Analyst',         'Cognizant',       'Pune, MH',       'Finance',    'Full-Time',  'Fresher',   '₹4-6 LPA',       'Analyze business requirements and translate them into technical specifications.',                                                'Excel, SQL, PowerPoint, Communication'),
('Python Developer',         'Zoho',            'Chennai, TN',    'Technology', 'Full-Time',  '1-3 years', '₹5-8 LPA',       'Develop backend services and APIs using Python and Django framework.',                                                          'Python, Django, MySQL, REST API'),
('Graphic Designer',         'Swiggy',          'Remote',         'Design',     'Remote',     'Fresher',   '₹2.5-4 LPA',     'Create engaging visual content for marketing campaigns and social media.',                                                       'Photoshop, Illustrator, Canva, Figma'),
('Software Testing Intern',  'HCL Technologies','Noida, UP',      'Technology', 'Internship', 'Fresher',   '₹12,000/month',  'Learn and perform manual and automated testing of web applications.',                                                           'Manual Testing, Selenium, JIRA, SQL'),
('Content Writer',           'BYJUS',           'Bangalore, KA',  'Education',  'Full-Time',  'Fresher',   '₹2.5-3.5 LPA',   'Create educational content for students across various subjects and skill levels.',                                             'Writing, Research, SEO, MS Word');

-- ============================================================
-- SAMPLE DATA: applications
-- ============================================================
INSERT INTO applications (user_id, job_id, status) VALUES
(1, 1, 'Pending'),
(1, 3, 'Reviewed'),
(2, 4, 'Accepted'),
(3, 2, 'Pending'),
(4, 5, 'Rejected'),
(5, 7, 'Reviewed');

-- ============================================================
-- USEFUL SELECT QUERIES
-- ============================================================

-- View all jobs
-- SELECT * FROM jobs;

-- View all users (without password)
-- SELECT id, name, email, phone, created_at FROM users;

-- View all applications with user and job details
-- SELECT
--   a.id          AS application_id,
--   u.name        AS applicant_name,
--   u.email       AS applicant_email,
--   j.title       AS job_title,
--   j.company     AS company,
--   j.location    AS location,
--   a.status      AS status,
--   a.applied_at  AS applied_on
-- FROM applications a
-- JOIN users u ON a.user_id = u.id
-- JOIN jobs  j ON a.job_id  = j.id
-- ORDER BY a.applied_at DESC;

-- Count applications per job
-- SELECT j.title, j.company, COUNT(a.id) AS total_applications
-- FROM jobs j
-- LEFT JOIN applications a ON j.id = a.job_id
-- GROUP BY j.id
-- ORDER BY total_applications DESC;

-- Find all jobs applied by a specific user
-- SELECT j.title, j.company, j.type, a.status, a.applied_at
-- FROM applications a
-- JOIN jobs j ON a.job_id = j.id
-- WHERE a.user_id = 1;
