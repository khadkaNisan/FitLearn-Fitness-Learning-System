# FitLearn — Fitness Learning Management System

FitLearn is a web-based fitness learning platform built with **ASP.NET Web Forms and C#**. It brings together an exercise library, structured fitness lessons, quizzes, workout planning, and member progress tracking in one application. The project also includes an administration area for managing learning and fitness content.

> **Project type:** ASP.NET Web Forms application  
> **Target framework:** .NET Framework 4.7.2  
> **Database:** Microsoft SQL Server (configured for SQL Server LocalDB during development)

## Features

### Public visitors
- Browse the exercise library and view exercise instructions, difficulty, target areas, and related learning resources.
- Explore learning modules and lessons.
- Register for an account or sign in.
- Send feedback through the contact page.

### Members
- View a personal dashboard and update account/profile details.
- Work through learning modules and record lesson completion.
- Take quizzes, receive scores, and review quiz attempts.
- Create and manage workout plans.
- Record workout sessions and view workout history and progress.
- Earn achievement badges based on activity.

### Administrators
- Use a separate administration dashboard.
- Manage users and account roles/status.
- Manage exercise categories and exercises.
- Manage learning modules and lessons.
- Manage quizzes, questions, and answer options.
- Manage achievement badges and review submitted feedback.

## Technology stack

| Area | Technology |
|---|---|
| Backend | C# and ASP.NET Web Forms |
| Framework | .NET Framework 4.7.2 |
| Data access | ADO.NET (`System.Data.SqlClient`) |
| Database | Microsoft SQL Server / SQL Server LocalDB |
| Frontend | HTML, CSS, JavaScript, ASP.NET server controls |
| UI framework | Bootstrap 5.3.3 (loaded from a CDN) |
| JavaScript library | jQuery 3.7.1 (loaded from a CDN) |
| IDE | Visual Studio with ASP.NET and web development support |

An internet connection is required when running the site if the Bootstrap and jQuery CDN resources are to be loaded.

## Application architecture

The application separates presentation, business logic, and database access:

```text
Browser
  |
  v
ASP.NET Web Forms pages (.aspx) and code-behind (.aspx.cs)
  |
  v
Business Logic Layer (BLL)
  |
  v
Data Access Layer (DAL)
  |
  v
Microsoft SQL Server
```

- **Pages, Account, Member, Admin:** Public pages, authentication, member features, and administration pages.
- **BLL:** Application rules, validation, authentication, quiz grading, workout operations, and progress-related logic.
- **Data_Access_Layer:** SQL Server queries and database operations.
- **Models:** Classes representing application entities and dashboard data.
- **Helpers:** Shared utilities, including password hashing, error logging, text handling, and image upload validation.
- **Masterpages:** Shared site layout and the administrator layout.
- **App_Data/CreateDatabase.sql:** Database creation and sample-data script.

## Requirements

Run the application on Windows with the following installed:

1. **Visual Studio** with the **ASP.NET and web development** workload.
2. The **.NET Framework 4.7.2 Developer Pack / Targeting Pack**.
3. **SQL Server Express LocalDB**, with the default instance name `(localdb)\MSSQLLocalDB`.
4. **SQL Server Management Studio (SSMS)** or another SQL Server tool to execute the database script. SSMS is optional if you use Visual Studio's SQL Server tools.

The repository contains both `FitLearn.sln` and `FitLearn.slnx`. Open the solution format supported by your installed Visual Studio version.

## Run the project locally

### 1. Get the source code

Clone your GitHub repository:

```bash
git clone https://github.com/<your-username>/<your-repository-name>.git
```

Alternatively, download the repository as a ZIP file from GitHub and extract it.

### 2. Create the database

The application is configured to use a local SQL Server database named `FitLearnDB`.

1. Open SQL Server Management Studio.
2. Connect using Windows Authentication to:

   ```text
   (localdb)\MSSQLLocalDB
   ```

3. Open `App_Data/CreateDatabase.sql` from the project.
4. Execute the script.
5. Confirm that the `FitLearnDB` database has been created.

> **Important — destructive database script:** `CreateDatabase.sql` checks for an existing database named `FitLearnDB` and drops it before creating a fresh one. Running this script will permanently remove the existing `FitLearnDB` database and its data. Use it only for a disposable development/demo database. Back up any data you need before executing it.

### 3. Check the connection string

The default connection string is already in `Web.config` and points to the LocalDB instance above. If your SQL Server instance or database name is different, update the `FitLearnDB` connection string in `Web.config` to match your local setup.

### 4. Open the solution in Visual Studio

1. Open `FitLearn.sln` (or `FitLearn.slnx` if supported) from the project folder.
2. Allow Visual Studio to load the web application.
3. If Visual Studio reports that the .NET Framework 4.7.2 targeting pack is missing, install it and reopen the solution.
4. Set **FitLearn** as the startup project if it is not already selected.

### 5. Run the website

Press **F5** to run with debugging or **Ctrl + F5** to run without debugging. The application's public home page is:

```text
Pages/Default.aspx
```

The site uses IIS Express when launched through Visual Studio.

## Demo login accounts

The database script inserts one administrator and five member accounts. All six seeded accounts use this demo password:

```text
Demo@123
```

| Role | Email |
|---|---|
| Administrator | `admin@fitlearn.local` |
| Member | `member1@fitlearn.local` |
| Member | `member2@fitlearn.local` |
| Member | `member3@fitlearn.local` |
| Member | `member4@fitlearn.local` |
| Member | `member5@fitlearn.local` |

These are sample accounts for local demonstration only. Do not use the demo password or seeded accounts for a live application.

## Main project structure

```text
FitLearn/
├── Account/                 # Login, registration, logout, and profile
├── Admin/                   # Administrator dashboard and management pages
├── App_Data/
│   └── CreateDatabase.sql   # SQL Server schema and sample data
├── BLL/                     # Business logic layer
├── Content/                 # CSS and exercise image assets
├── Data_Access_Layer/       # SQL Server data access classes
├── Errors/                  # Custom 404 and 500 pages
├── Helpers/                 # Shared helper classes
├── Masterpages/             # Shared site and admin layouts
├── Member/                  # Member dashboard, plans, quizzes, and progress
├── Models/                  # Application entity models
├── Pages/                   # Public home, exercise, learning, and contact pages
├── Scripts/                 # Client-side JavaScript
├── FitLearn.csproj
├── FitLearn.sln
├── FitLearn.slnx
├── Global.asax
├── Web.config
└── README.md
```

## Notes before deployment

- This project is configured for **local development with SQL Server LocalDB**. A hosted application will need a reachable SQL Server database and an appropriate production connection string.
- `Web.config` currently has development settings, including `debug="true"`, and a demo-password app setting. Review and change development settings before deploying to a public server. Do not commit real database passwords, API keys, or other production secrets.
- Remove or replace the seeded demo accounts before using the application with real users.
- The current password helper uses salted PBKDF2-SHA1 with 10,000 iterations. Review and strengthen the password-hashing configuration before production use.
- FitLearn is an educational fitness platform. It is not a medical, physiotherapy, or clinical service and does not replace advice from a qualified professional.
- No license file is included in the supplied project. Add a license before inviting others to reuse or distribute the code.

## Database contents

`App_Data/CreateDatabase.sql` creates the application's tables for users and profiles, roles, exercise categories and exercises, learning modules and lessons, lesson progress, quizzes and attempts, workout plans and exercise items, workout logs, badges, and feedback. It also inserts demo records to make the site usable after initial setup.

## Contributing

For personal or academic development, create a branch for each change, test the application locally, and submit a pull request with a clear description of the update. Do not include Visual Studio cache folders, compiled output, local database files, or personal configuration files in commits; the included `.gitignore` excludes common generated files.
