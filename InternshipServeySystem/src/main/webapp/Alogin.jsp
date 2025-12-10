<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login Page</title>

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
</style>
</head>
<body>
	<form method="post" action="adminLogin" >
        <fieldset>
            <legend id="reg">Admin</legend>
            
            <label for="AdminID">ADMIN ID</label>
            <input type="text" name="AdminID" id="AdminID" placeholder="Enter your ID" required autocomplete="off">
            
            <label for="Password">PASSWORD</label>
            <input type="password" name="Password" id="Password" placeholder="Enter your Password" required autocomplete="off">
            
            <button type="submit" name="submit"><b>Submit</b></button>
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
    });
</script>

</body>
</html>