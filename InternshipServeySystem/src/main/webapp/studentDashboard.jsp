<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Dashboard</title>
<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f7f6;
        color: #333;
        display: flex;
        min-height: 100vh;
    }

    .sidebar {
        width: 240px;
        background: #2c3e50;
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
        background: #1abc9c;
    }

    .sidebar-nav {
        flex: 1;
    }

    .sidebar-nav a {
        display: block;
        padding: 1rem 1.5rem;
        color: #ecf0f1;
        text-decoration: none;
        font-size: 1.05rem;
        transition: background-color 0.3s ease;
    }

    .sidebar-nav a:hover, .sidebar-nav a.active {
        background-color: #34495e;
    }
    
    .sidebar-nav a.logout {
        margin-top: auto;
        border-top: 1px solid #34495e;
        color: #e74c3c;
        font-weight: bold;
    }
    
    .sidebar-nav a.logout:hover {
        background-color: #c0392b;
        color: white;
    }

    .main-content {
        margin-left: 240px; 
        flex: 1; 
        padding: 2rem;
    }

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
        color: #1abc9c;
    }
    
    .profile-details dt {
        font-weight: 600;
        color: #555;
        font-size: 0.9rem;
    }
    
    .profile-details dd {
        margin-left: 0;
        margin-bottom: 0.75rem;
        font-size: 1.1rem;
        word-break: break-all; 
    }
    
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
    
    .announcements-list li {
        list-style: none;
        padding-bottom: 0.5rem;
        margin-bottom: 0.5rem;
        border-bottom: 1px solid #eee;
    }
    .announcements-list li:last-child {
        border-bottom: none;
    }
    
</style>
</head>
<body>

    <nav class="sidebar">
        <div class="sidebar-header">
            ISS Portal
        </div>
        <div class="sidebar-nav">
            <a href="#" class="active">📊 Dashboard</a>
            <a href="#">👤 My Profile</a>
            <a href="Internship_details.jsp">💼 My Internship</a>
            <a href="Placements.jsp">🏆 Placements</a>
            
            <a href="logout" class="logout">🚪 Logout</a>
        </div>
    </nav>
    
    <main class="main-content">
    
        <header class="header">
            <h1>Welcome, ${sessionScope.user.name}</h1>
            <div class="user-info">
                Student Dashboard
            </div>
        </header>

        <div class="dashboard-grid">
        
            <div class="card">
                <h3>👤 My Profile</h3>
                <dl class="profile-details">
                    <dt>Name</dt>
                    <dd>${sessionScope.user.name}</dd>
                    
                    <dt>USN</dt>
                    <dd>${sessionScope.user.usn}</dd>
                    
                    <dt>Department</dt>
                    <dd>${sessionScope.user.department}</dd>
                    
                    <dt>Email</dt>
                    <dd>${sessionScope.user.email}</dd>
                </dl>
            </div>
            
            <div class="card">
                <h3>💼 Internship Status</h3>
                <dl class="profile-details">
                    <dt>Company</dt>
                    <dd>Tech Innovators Inc.</dd>
                    
                    <dt>Role</dt>
                    <dd>Software Engineer Intern</dd>
                    
                    <dt>Status</dt>
                    <dd style="color: #e67e22; font-weight:bold;">Pending Approval</dd>
                    
                    <dt>Submission Deadline</dt>
                    <dd>Dec 1, 2025</dd>
                </dl>
            </div>
            
            <div class="card">
                <h3>⚡ Quick Actions</h3>
                <div class="quick-actions">
                    <a href="Internship_details.jsp">Submit/Update Internship</a>
                    <a href="Placements.jsp">View Placement Offers</a>
                    <a href="#">Download Survey PDF</a>
                </div>
            </div>
            
            <div class="card">
                <h3>📢 Recent Announcements</h3>
                <ul class="announcements-list">
                    <li>New placement opportunities from 'FutureSoft' posted.</li>
                    <li>Reminder: Q2 internship survey deadline is Nov 30th.</li>
                    <li>Pre-placement talk by 'DataSystems' on Nov 20th.</li>
                </ul>
            </div>
            
        </div>
    </main>

</body>
</html>