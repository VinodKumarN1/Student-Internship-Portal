<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Registration</title>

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
        padding: 20px;
    }

    form {
        background: rgba(255, 255, 255, 0.95);
        padding: 2.5rem;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 500px;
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
    input[type="email"],
    input[type="password"],
    input[type="tel"],
    input[type="number"],
    select {
        width: 100%;
        padding: 0.75rem;
        margin-bottom: 1rem;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 1rem;
    }
    
    input:focus, select:focus {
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
	<form method="post" action="register" id="registrationForm">
        <fieldset>
            <legend id="reg">REGISTER</legend>
            
            <label for="USN">USN</label> 
            <input type="text" name="USN" id="USN" placeholder="Enter UserID" required autocomplete="off">
            
            <label for="Name">NAME</label>      
            <input type="text" name="Name" id="Name" placeholder="Enter Name" required  autocomplete="off">
            
            <label for="Email">EMAIL</label>      
            <input type="email" name="Email" id="Email" placeholder="Enter Email-Id" required autocomplete="off">
            
            <label for="Password">PASSWORD</label>  
            <input type="password" name="Password" id="password" placeholder="Enter Password" required autocomplete="off">
            
            <label for="ConfirmPassword">CONFIRM PASSWORD</label> 
            <input type="password" name="ConfirmPassword" id="confirmPassword" placeholder="Re-Enter Password" required autocomplete="off">

            <label for="Phone">MOBILE NUMBER</label> 
            <input type="tel" name="Phone" id="Phone" placeholder="Enter valid mobile no." maxlength="10" required autocomplete="off">
            
            <label for="Department">DEPARTMENT</label>      
            <select name="Department" id="Department" required>
                <option value="">Select...</option>
                <option value="CSE">Computer Science Engineering</option>
                <option value="ISE">Information Science Engineering</option>
                <option value="ECE">Electronics and Communication</option>
                <option value="MECH">Mechanical Engineering</option>
                <option value="CIVIL">Civil Engineering</option>
            </select>  
            
            <label for="Year">GRADUATION YEAR</label>
            <input type="number" name="Grad" id="Year" min="2021" max="2099" step="1" value="2024" required />
            
            <button type="submit" name="submit"><b>SUBMIT</b></button>
            <br>
            <a href="Studentlogin.jsp">Already Have an Account?</a>
        </fieldset>
    </form>

<script>
    document.addEventListener("DOMContentLoaded", function() {

        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('registration') === 'success') {
            Swal.fire({
                icon: 'success',
                title: 'Registration Successful!',
                text: 'You can now log in with your credentials.',
                confirmButtonColor: '#667eea'
            });
        }

        <c:if test="${not empty errorMessage}">
            Swal.fire({
                icon: 'error',
                title: 'Registration Failed',
                text: '${errorMessage}',
                confirmButtonColor: '#d33'
            });
        </c:if>

        const form = document.getElementById('registrationForm');
        form.addEventListener('submit', function(event) {
            
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                event.preventDefault(); 
                
                Swal.fire({
                    icon: 'error',
                    title: 'Oops...',
                    text: 'Passwords do not match! Please check and try again.',
                    confirmButtonColor: '#d33'
                });
            }
            
        });
    });
</script>

</body>
</html>