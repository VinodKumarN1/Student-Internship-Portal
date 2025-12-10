<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>ISS - Student Login</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        padding-top: 60px;
    }

    #main {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        background: rgba(0, 0, 0, 0.7);
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }

    nav ul {
        list-style-type: none;
        display: flex;
        justify-content: flex-end;
        padding: 0 20px;
    }

    nav ul li {
        margin: 0;
    }

    nav ul li a {
        display: block;
        padding: 20px 15px;
        color: white;
        text-decoration: none;
        font-weight: bold;
        transition: background-color 0.3s ease;
    }

    nav ul li a:hover {
        background-color: rgba(255, 255, 255, 0.1);
    }

    form {
        background: rgba(255, 255, 255, 0.95);
        padding: 2.5rem;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 400px;
    }

    fieldset {
        border: none;
    }

    legend {
        font-size: 2rem;
        font-weight: bold;
        text-align: center;
        color: #333;
        margin-bottom: 1.5rem;
    }

    label {
        display: block;
        margin-bottom: 0.5rem;
        font-weight: 600;
        color: #555;
    }

    input[type="text"],
    input[type="password"] {
        width: 100%;
        padding: 0.75rem;
        margin-bottom: 1.5rem;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 1rem;
    }
    
    input:focus {
        border-color: #667eea;
        outline: none;
        box-shadow: 0 0 5px rgba(102,126,234,0.5);
    }

    button[type="submit"] {
        width: 100%;
        padding: 0.85rem;
        border: none;
        border-radius: 8px;
        background-color: #667eea;
        color: white;
        font-size: 1.1rem;
        font-weight: bold;
        cursor: pointer;
        transition: background-color 0.3s ease;
        margin-top: 1rem;
    }

    button[type="submit"]:hover {
        background-color: #5a6bcd;
    }

    form a {
        display: block;
        text-align: center;
        margin-top: 1.5rem;
        color: #555;
        text-decoration: none;
        transition: color 0.3s ease;
    }

    form a:hover {
        color: #667eea;
        text-decoration: underline;
    }
</style>
</head>
<body>
	<div id="main">
		<nav>
			<ul>
				<li><a href="index.jsp">Home</a></li>
				<li><a href="Gallery.jsp">Gallery</a></li>
				<li><a href="Alogin.jsp">Admin</a></li>
			</ul>
		</nav>
	</div>

	<form action="studentLogin" method="post">
		<fieldset>
			<legend id="reg">Student</legend>

			<label for="USN">USN</label>
            <input type="text" name="USN" id="USN" maxlength="10" placeholder="Enter your USN" required autocomplete="off">
            
            <label for="Password">Password</label>
			<input type="password" name="Password" id="Password" placeholder="Enter your Password" required autocomplete="off">
			
			<button type="submit" name="submit">
				<b>Submit</b>
			</button>

			<a href="Studentreg.jsp">Register Here</a>
		</fieldset>
	</form>

<script>
    document.addEventListener("DOMContentLoaded", function() {

        <c:if test="${not empty errorMessage}">
            Swal.fire({
                icon: 'error',
                title: 'Login Failed',
                text: '${errorMessage}',
                confirmButtonColor: '#d33'
            });
        </c:if>

        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('reg') === 'success') {
            Swal.fire({
                icon: 'success',
                title: 'Registration Successful!',
                text: 'You can now log in.',
                confirmButtonColor: '#667eea'
            });
            
            history.replaceState(null, '', window.location.pathname);
        }
    });
</script>

</body>
</html>