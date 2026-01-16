# Team Directory Application

## Overview
This project is a full-stack Team Directory application that uses a ColdFusion back-end to serve employee data via a RESTful API. The front-end is built using React (Vite), displaying a list of employees in a user-friendly interface with real-time search filtering.

## Technologies Used
- **Backend:** Adobe ColdFusion 2025 (REST API)
- **Frontend:** React + Vite
- **Database:** SQLite
- **Styling:** CSS Modules / In-component styles

## Setup Instructions

### 1. Database Setup
1.  Locate the `employees.db` file in the `database/` folder of this project.
2.  Place this file in an accessible folder on your system (e.g., `C:\ColdFusion2025\db\`).
3.  **Alternative:** You can run the included SQL script (`database/employees.sql`) to generate the table and data manually.

### 2. ColdFusion Setup (Backend)
1.  **Datasource:**
    * Log in to ColdFusion Administrator.
    * Create a new Datasource named **`TeamDirectoryDS`**.
    * Point it to the `employees.db` file (select "SQLite" as the driver).
2.  **API Files:**
    * Copy the contents of the `backend/` folder (`EmployeeService.cfc` and `Application.cfc`).
    * Place them in your webroot (e.g., `C:\ColdFusion2025\wwwroot\team-directory\api\`).
3.  **CORS:**
    * `Application.cfc` is configured to automatically handle Global CORS headers (`Access-Control-Allow-Origin: *`), allowing the React frontend to communicate securely with the backend.

### 3. React Setup (Frontend)
1.  Open a terminal in the `frontend/` folder.
2.  Run `npm install` to install dependencies.
3.  Run `npm run dev` to start the development server.
4.  Open `http://localhost:5173` in your browser to view the app.

## Features & Functionality
* **RESTful API:** The ColdFusion backend exposes an endpoint (`/rest/employees/get`) that queries the SQLite database and returns JSON.
* **Data Transformation:** The frontend converts ColdFusion's query format (`COLUMNS`/`DATA`) into a standard array of objects for easier rendering.
* **Search (Bonus):** Client-side filtering allows users to search by FirstName, LastName, or Role instantly.

## Project File Structure
```text
TeamDirectory_Project/
│
├── backend/
│   ├── Application.cfc      # Handles Global CORS & App Settings
│   └── EmployeeService.cfc  # The REST API Endpoint
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   └── EmployeeList.jsx # Component that fetches & displays data
│   │   └── App.jsx          # Main React Entry point
│   └── package.json
│
├── database/
│   ├── employees.db         # Pre-filled SQLite database
│   └── employees.sql        # Schema script for reference
│
└── README.md

## 🎥 Project Demo:
https://drive.google.com/file/d/1vFChOnltmuOPrTA7Qch6x9EUZd5ltYBv/view?usp=sharing