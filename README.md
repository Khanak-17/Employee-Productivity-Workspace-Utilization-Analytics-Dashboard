# 📊 Employee Productivity & Workspace Utilization Analytics Dashboard

### Python · SQL · Power BI · DAX · Power Query
This project presents an interactive Workspace Utilization Analytics Dashboard developed using Power BI to analyze employee desk-booking behavior, attendance patterns, and productivity across Office, Hybrid, and Remote work modes.

It enables HR and Facilities teams to identify underutilized office space, compare productivity across work modes, and make data-driven decisions on desk allocation and real estate planning through interactive visualizations and dynamic filtering.

📸 Dashboard Preview

Show Image

Interactive Power BI dashboard showing desk utilization trends, work-mode comparison, department-wise breakdown, and productivity metrics.

🎯 Business Problem

Post-pandemic, most organizations now operate on flexible work models — full office, full remote, or hybrid (e.g. 2 days office / 3 days remote) — but continue to maintain office space sized for a fully in-office workforce. This creates a hidden cost problem: companies don't have visibility into how efficiently their office space is actually being used across different work modes, leading to unnecessary real estate and facilities spend.

This dashboard gives HR and Facilities teams the data-driven evidence needed to right-size office space and desk-booking policy without impacting employee productivity.

📂 Dataset Overview

The dataset contains ~12,900 daily attendance and productivity records across 150 employees and 7 departments, spanning 6 months (Feb–Jul 2026), with the following attributes:

Employee Demographics (Department, Team, Manager, Work Mode)
Daily Attendance Records
Desk Booking Status
Hours Logged & Meeting Hours
Projects Completed
Join Date

Note: Workspace/desk-booking data is internal to company HR and facilities systems and isn't publicly available. This dataset was synthetically generated in Python using realistic, work-mode-specific behavioral patterns (e.g. Office employees book desks ~94% of days, Hybrid ~55–75%, Remote ~15%) to closely simulate real organizational data.

⚙️ Tools & Technologies
Tool	Purpose
Power BI	Dashboard creation & data visualization
Python	Synthetic dataset generation (Faker, NumPy, Pandas)
SQL	Data extraction, aggregation & schema design
DAX	KPI measures & calculated logic
Power Query	Data transformation
📊 Dashboard Features
1. 📈 KPI Overview

Interactive KPI cards displaying:

Desk Utilization %
Average Hours Logged
Total Projects Completed
Office vs Hybrid Utilization Gap
Idle Desk Days

These metrics dynamically update based on selected filters and slicers.

2. 🏢 Department-wise Utilization Analysis

Analyze desk utilization across all 7 departments:

Operations, Sales, HR, Marketing, Finance, Customer Support, Engineering

Helps identify departments with the lowest space efficiency.

3. 🖥️ Work Mode Comparison

Visualizes utilization and productivity across:

Office
Hybrid
Remote

Helps Facilities teams quantify the exact utilization gap between work modes.

4. 👥 Team & Manager Drill-down

Provides team-level insights including:

Team-wise Productivity Index
Manager-level filtering via slicers

Useful for identifying high- and low-performing teams independent of work mode.

5. 🪑 Idle Desk-Day Analysis

Includes analysis of:

Desks booked but underused (< 4 hours logged)
Department-wise idle-day counts

Helps pinpoint where booked-but-unused capacity is highest.

6. 📅 Monthly Trend Analysis

Tracks utilization and productivity over the full 6-month window to spot seasonal or month-over-month shifts.

📉 Trends Analysis
🖥️ Work Mode Utilization Gap

Hybrid-mode teams show 20.77 percentage points lower desk utilization than Office teams (76.32% vs 97.09%), despite logging nearly identical average hours (8.18 vs 8.20 hrs/day) — indicating a desk-allocation mismatch rather than a productivity issue.

🏢 Department-Level Patterns

Engineering and Customer Support — the departments with the highest share of Hybrid/Remote employees — show the lowest overall utilization, while Operations and Sales (more office-heavy departments) show the highest.

🪑 Idle Capacity

A meaningful share of booked desks across Hybrid teams are logged with under 4 hours of activity, suggesting desks are being reserved but not fully used.

💡 Key Insights
Office-based employees show ~97% desk utilization vs ~76% for Hybrid employees
Hours logged remain nearly identical across all work modes — productivity is not the driver of the utilization gap
Hybrid and Remote-heavy departments (Engineering, Customer Support) show the most idle desk-days
Utilization patterns remain broadly consistent month-over-month, indicating a structural rather than seasonal issue
✅ Recommendations
🪑 Desk Allocation Right-Sizing

Reduce reserved desk capacity for Hybrid teams in line with their actual ~76% utilization rate, freeing up space for shared/hot-desking arrangements.

🏢 Real Estate Cost Optimization

Use department-level utilization data to inform office space downsizing or consolidation decisions without affecting employee output.

📅 Policy Review

Introduce a desk-booking cap or hot-desking model for Hybrid/Remote-heavy departments to reduce idle-desk days.

📊 Continued Monitoring

Track utilization monthly post-policy-change to validate real estate savings without productivity trade-offs.

🚀 Usage Instructions
Open the Power BI dashboard file workspace_analytics.pbix
Load dim_employees.csv and fact_attendance_productivity.csv if required
Navigate through dashboard pages
Apply filters using:
Department
Team
Manager
Work Mode
Analyze workspace utilization and productivity trends
📁 Repository Structure
bash
Employee-Productivity-Workspace-Utilization-Analytics/
├── workspace_analytics.pbix              # Power BI dashboard file
├── dim_employees.csv                     # Employee dimension dataset
├── fact_attendance_productivity.csv      # Daily attendance/productivity dataset
├── generate_data.py                      # Synthetic dataset generator script
├── sql_setup.sql                         # Schema + SQL analysis queries
├── dax_measures.txt                      # DAX measures used in the report
├── dashboard-preview.png                 # Dashboard screenshot
└── README.md                             # Project documentation
📄 License

This project is intended for educational, analytical, and portfolio purposes only.
