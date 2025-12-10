<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Welcome to ISS</title>
<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
    }

    #main {
        width: 100%;
        background: rgba(0, 0, 0, 0.7);
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        position: fixed;
        top: 0;
        left: 0;
        z-index: 1000;
    }

    nav ul {
        list-style-type: none;
        display: flex;
        justify-content: flex-end;
        padding: 0 20px;
    }

    nav ul li a {
        display: block;
        padding: 20px 15px;
        color: white;
        text-decoration: none;
        font-weight: bold;
        transition: background-color 0.3s ease;
    }

    nav ul li a.active,
    nav ul li a:hover {
        background-color: #667eea;
    }

    .hero-container {
        flex: 1; 
        display: flex;
        justify-content: center;
        align-items: center;
        text-align: center;
        padding: 100px 20px 20px; 
    }

    .hero-content {
        max-width: 600px;
        background: rgba(0, 0, 0, 0.2);
        padding: 2.5rem;
        border-radius: 15px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }

    .hero-content h1 {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 1rem;
    }

    .hero-content p {
        font-size: 1.2rem;
        line-height: 1.6;
        margin-bottom: 2rem;
    }

    .cta-buttons {
        display: flex;
        justify-content: center;
        gap: 20px;
    }

    .btn {
        display: inline-block;
        padding: 12px 25px;
        border: none;
        border-radius: 8px;
        text-decoration: none;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: transform 0.2s ease, background-color 0.3s ease, box-shadow 0.3s ease;
    }

    .btn-primary {
        background-color: #667eea;
        color: white;
    }

    .btn-primary:hover {
        background-color: #5a6bcd;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }

    .btn-secondary {
        background-color: #f4f4f4;
        color: #333;
    }

    .btn-secondary:hover {
        background-color: #ddd;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }

    footer {
        text-align: center;
        padding: 20px;
        background: rgba(0, 0, 0, 0.7);
        width: 100%;
        font-size: 0.9rem;
    }

</style>
</head>
<body>
	<div id="main">
        <nav>  
            <ul>
                <li><a href="index.jsp" class="active">Home</a></li>
                <li><a href="Alogin.jsp">Admin</a></li>
                <li><a href="Studentlogin.jsp">Student</a></li>
            </ul>
        </nav>
    </div>
    
    <div class="hero-container">
        <div class="hero-content">
            <h1>Welcome to the Internship Survey System</h1>
            <p>
                Your central hub for managing and participating in internship surveys.
                Please select your role to continue.
            </p>
            
            <div class="cta-buttons">
                <a href="Studentlogin.jsp" class="btn btn-primary">Student Login</a>
                <a href="Alogin.jsp" class="btn btn-secondary">Admin Login</a>
            </div>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2025 Internship Survey System. All rights reserved.</p>
    </footer>

</body>
</html>