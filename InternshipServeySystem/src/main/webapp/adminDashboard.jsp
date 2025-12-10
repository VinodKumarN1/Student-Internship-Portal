<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard</title>
<style>
    /* Basic reset and font setup */
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f7f6; /* Light grey background */
        color: #333;
        display: flex;
        min-height: 100vh;
    }

    /* --- Sidebar Navigation --- */
    .sidebar {
        width: 240px;
        background: #2c3e50; /* Dark blue/grey */
        color: white;
        position: fixed;
        height: 100%;
        display: flex;
        flex-direction: column;
    }

    .sidebar-header {
        padding: 1.5rem;
        text-align: center;
        font-size: 1.25rem;
        font-weight: bold;
        background: #e74c3c; /* Admin theme color (red) */
    }

    .sidebar-nav {
        flex: 1; /* Makes nav fill remaining space */
    }

    .sidebar-nav a {
        display: block;
        padding: 1rem 1.5rem;
        color: #ecf0f1; /* Light grey text */
        text-decoration: none;
        font-size: 1.05rem;
        transition: background-color 0.3s ease;
    }

    .sidebar-nav a:hover, .sidebar-nav a.active {
        background-color: #34495e; /* Darker highlight on hover */
    }
    
    .sidebar-nav a.logout {
        margin-top: auto; /* Pushes logout to the bottom */
        border-top: 1px solid #34495e;
        color: #e74c3c;
        font-weight: bold;
    }
    
    .sidebar-nav a.logout:hover {
        background-color: #c0392b;
        color: white;
    }

    /* --- Main Content Area --- */
    .main-content {
        margin-left: 240px; 
        flex: 1; 
        padding: 2rem;
    }

    /* --- Header Bar --- */
    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: #ffffff;
        padding: 1rem 2rem;
        border-radius: 8px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        margin-bottom: 2rem;
    }

    .header h1 {
        font-size: 1.8rem;
        color: #333;
    }

    .user-info {
        font-size: 1rem;
        color: #555;
    }

    /* --- Dashboard Grid (Cards) --- */
    .dashboard-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 1.5rem;
    }

    .card {
        background: #ffffff;
        padding: 1.5rem;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .card h3 {
        font-size: 1.25rem;
        margin-bottom: 1rem;
        color: #e74c3c; /* Admin theme color for titles */
    }
    
    /* --- Specific Card Styles --- */
    
    /* Stats Card */
    .kpi-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 1rem;
        text-align: center;
    }
    
    .kpi-item .number {
        font-size: 2rem;
        font-weight: bold;
        color: #2c3e50;
    }
    
    .kpi-item .label {
        font-size: 0.9rem;
        color: #777;
    }
    
    /* Quick Actions Card */
    .quick-actions a {
        display: block;
        background: #667eea;
        color: white;
        padding: 0.75rem 1rem;
        text-decoration: none;
        border-radius: 5px;
        margin-bottom: 0.5rem;
        text-align: center;
        font-weight: 600;
        transition: background-color 0.3s ease;
    }
    
    .quick-actions a:hover {
        background: #5a6bcd;
    }
    
    /* List-based Card (for Companies & Approvals) */
    .recent-list {
        list-style: none;
    }
    .recent-list li {
        padding: 0.75rem 0;
        border-bottom: 1px solid #eee;
        font-size: 1rem;
    }
    .recent-list li:last-child {
        border-bottom: none;
    }
    .recent-list li span {
        font-size: 0.9rem;
        color: #777;
        display: block;
    }
    
</style>
</head>
<body>

    <nav class="sidebar">
        <div class="sidebar-header">
            Admin Panel
        </div>
        <div class="sidebar-nav">
            <a href="#" class="active">📊 Dashboard</a>
            <a href="studentdetails.jsp">🎓 View Students</a>
            <a href="update_company_details.jsp">🏢 Manage Companies</a>
            <a href="#">📋 View Internships</a>
            <a href="#">📈 Reports</a>
            
            <a href="logout" class="logout">🚪 Logout</a>
        </div>
    </nav>
    
    <main class="main-content">
    
        <header class="header">
            <h1>Welcome, Admin ${sessionScope.user.name}</h1>
            <div class="user-info">
                Admin Control Panel
            </div>
        </header>

        <div class="dashboard-grid">
        
            <div class="card">
                <h3>📊 Dashboard Stats</h3>
                <div class="kpi-grid">
                    <div class="kpi-item">
                        <div class="number">452</div>
                        <div class="label">Total Students</div>
                    </div>
                    <div class="kpi-item">
                        <div class="number">34</div>
                        <div class="label">Total Companies</div>
                    </div>
                    <div class="kpi-item">
                        <div class="number">156</div>
                        <div class="label">Internships Submitted</div>
                    </div>
                    <div class="kpi-item">
                        <div class="number">12</div>
                        <div class="label">Pending Approvals</div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <h3>🏢 Recently Added Companies</h3>
                <ul class="recent-list">
                    <li>Tech Innovators Inc.</li>
                    <li>FutureSoft Solutions</li>
                    <li>DataSystems Analytics</li>
                    <li>GreenTech Renewables</li>
                    <li>QuantumLeap AI</li>
                </ul>
            </div>
            
            <div class="card">
                <h3>⚡ Quick Actions</h3>
                <div class="quick-actions">
                    <a href="studentdetails.jsp">View Student Details</a>
                    <a href="update_company_details.jsp">Update Company Details</a>
                    <a href="#">Approve Internships</a>
                    <a href="#">Generate Report</a>
                </div>
            </div>
            
            <div class="card">
                <h3>⏳ Pending Approvals</h3>
                <ul class="recent-list">
                    <li>
                        Vinod Kumar (1AM21IS113)
                        <span>Internship at Tech Innovators Inc.</span>
                    </li>
                </ul>
            </div>
            
        </div>
    </main>

</body>
</html>