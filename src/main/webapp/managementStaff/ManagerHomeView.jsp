<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manager Home</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #fafafa;
        margin: 40px;
        color: #222;
    }
    h1 {
        color: #0066cc;
        text-align: center;
        margin-bottom: 40px;
    }
    h2 {
        margin-bottom: 10px;
        color: #222;
        text-align: center;
    }
    .info {
        display: flex;
        gap: 40px;
        margin-bottom: 30px;
        justify-content: center;      
        width: 400px;
        margin-left: auto;
        margin-right: auto;
    }
    .info p {
        margin: 0;
    }
    .main-functions {
        margin-top: 30px;
        text-align: center;          
    }
    .btn {
        background-color: #007bff;
        color: #fff;
        border: none;
        padding: 8px 16px;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
    }
    .btn:hover {
        background-color: #0056b3;
    }
</style>

</head>
<body>
	<%
    // ⚙️ Khai báo session trực tiếp trong JSP
    session.setAttribute("role", "manager");
	%>

	<h1>RESTAURANT MANAGEMENT SYSTEM</h1>

	<h2>Manager Info</h2>
	<div class="info">
		<p><strong>Name:</strong> TRAN Van C</p>
		<p><strong>Customer ID:</strong> M001</p>
	</div>

	<div class="main-functions">
		<h2>Main Functions of the System</h2>
		<a href="/Restman/combo">
	  		<button id="subMenuCombo" class="btn">Combo Menu</button>
		</a>
	</div>
</body>
</html>
