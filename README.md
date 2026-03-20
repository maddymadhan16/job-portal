# 💼 Online Job Portal — JobHunt

A full-stack web application where users can search, filter, and apply for job listings online.

## 🚀 Live Features

- 🔐 **User Authentication** — Register & Login with profile management
- 🔍 **Job Search & Filters** — Search by title/skill, filter by category, type, and experience
- 📋 **Job Listings** — Browse 500+ jobs with company, location, salary, and skill details
- ✅ **Apply for Jobs** — One-click apply with duplicate application prevention
- 📁 **My Applications** — Track all submitted applications with status
- ↩️ **Withdraw Application** — Cancel applications anytime
- 📱 **Responsive Design** — Fully mobile-friendly layout

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| HTML5 | Page structure & semantic markup |
| CSS3 | Styling, responsive layout, animations |
| JavaScript (ES6+) | Frontend logic, DOM manipulation |
| MySQL | Database (users, jobs, applications) |
| Git & GitHub | Version control |

## 📁 Project Structure

```
job-portal/
├── index.html            # Home page with hero search & featured jobs
├── jobs.html             # All jobs with filters (category, type, experience)
├── applications.html     # User's submitted applications
├── login.html            # Register & Login forms
├── css/
│   └── style.css         # Complete stylesheet
├── js/
│   ├── jobs-data.js      # Jobs dataset (12 sample jobs)
│   └── main.js           # Shared utility functions
└── README.md
```

## 🗄️ Database Schema (MySQL)

```sql
-- Users Table
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  phone VARCHAR(15),
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Job Listings Table
CREATE TABLE jobs (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(200) NOT NULL,
  company VARCHAR(100) NOT NULL,
  location VARCHAR(100),
  category VARCHAR(50),
  type ENUM('Full-Time', 'Part-Time', 'Internship', 'Remote'),
  experience VARCHAR(50),
  salary VARCHAR(50),
  description TEXT,
  skills VARCHAR(255),
  posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Applications Table
CREATE TABLE applications (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  job_id INT NOT NULL,
  status ENUM('Pending', 'Reviewed', 'Accepted', 'Rejected') DEFAULT 'Pending',
  applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (job_id) REFERENCES jobs(id),
  UNIQUE KEY unique_application (user_id, job_id)
);
```

## ⚙️ How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/maddymadhan16/job-portal.git
   ```
2. Open `index.html` in your browser — no server needed for the frontend.
3. For full backend: import the SQL schema above into MySQL Workbench.

## 📸 Pages Overview

| Page | Description |
|------|-------------|
| `index.html` | Home with hero search, stats, featured jobs, categories |
| `jobs.html` | All jobs with live search + 4 filter dropdowns |
| `applications.html` | User's application tracker with withdraw option |
| `login.html` | Register & Login with form validation |

## 👨‍💻 Developer

**Madhankumar M** — Full Stack Developer Intern  
📧 madhankumar0948@gmail.com  
🔗 [LinkedIn](https://linkedin.com/in/madhankumar-m) | [GitHub](https://github.com/maddymadhan16)
