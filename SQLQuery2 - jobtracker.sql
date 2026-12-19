Create Database jobtracker;

CREATE TABLE job_applications (
    id              INT PRIMARY KEY,
    company_name    VARCHAR(100) NOT NULL,
    job_title       VARCHAR(100) NOT NULL,
    location        VARCHAR(100),
    status          VARCHAR(30) DEFAULT 'Applied',
    date_applied    DATE,
    notes           TEXT
);

INSERT INTO job_applications (id, company_name, job_title, location, status, date_applied, notes)
VALUES
    (1, 'Takealot', 'Junior Developer', 'Cape Town', 'Interview', '2026-12-01', 'Recruiter called; technical test next'),
    (2, 'Standard Bank', 'IT Intern', 'Remote', 'Applied', '2026-12-05', 'Applied through company website'),
    (3, 'Checkers Sixty60', 'Data Clerk', 'Cape Town', 'Rejected', '2026-11-20', 'Email said role was filled'),
    (4, 'Vodacom', 'Helpdesk Trainee', 'Hybrid', 'Applied', '2026-12-10', 'Follow up in one week');

    -- 1. View all applications
SELECT * FROM job_applications;

-- 2. Filter: see only jobs you are still waiting on or interviewing for
SELECT company_name, job_title, status
FROM job_applications
WHERE status IN ('Applied', 'Interview');

-- 3. Sort: show your most recent applications first
SELECT company_name, job_title, date_applied
FROM job_applications
ORDER BY date_applied DESC;

-- 4. Count: see how many applications are in each status
SELECT status, COUNT(*) AS total
FROM job_applications
GROUP BY status;

-- 5. Update: change a job's status after getting good news
UPDATE job_applications
SET status = 'Offer',
    notes = 'Received job offer!'
WHERE id = 1;

-- 6. Delete: remove a row you no longer want to track
DELETE FROM job_applications
WHERE id = 3;
