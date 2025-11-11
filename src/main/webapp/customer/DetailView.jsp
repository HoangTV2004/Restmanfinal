<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><c:out value="${food.name}" /></title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8f9fa;
        margin: 40px;
    }
    .container {
        background-color: #fff;
        max-width: 600px;
        margin: 40px auto;
        padding: 32px;
        box-shadow: 0 0 12px rgba(0,0,0,0.08);
        border-radius: 12px;
    }
    h2 {
        text-align: center;
        color: #007bff;
        margin-bottom: 28px;
        font-size: 28px;
        letter-spacing: 1px;
    }
    .detail {
        display: flex;
        justify-content: space-between;
        align-items: center;
        font-size: 18px;
        background: #f9f9f9;
        margin-bottom: 14px;
        padding: 9px 18px 9px 18px;
        border-radius: 5px;
        box-sizing: border-box;
    }
    .detail strong {
        color: #333;
        min-width: 140px;
        display: inline-block;
        font-weight: bold;
    }
    .actions {
        display: flex;
        justify-content: flex-end;
        gap: 15px;
        margin-top: 36px;
    }
    .btn-back, .btn-order {
        background-color: #007bff;
        color: #fff;
        border: none;
        padding: 8px 16px;
        border-radius: 4px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.2s;
    }
    .btn-back {
        background-color: #6c757d;
    }
    .btn-back:hover {
        background-color: #495057;
    }
    .btn-order:hover {
        background-color: #0056b3;
    }
    @media (max-width: 600px) {
        .container {
            padding: 10px;
        }
        .detail {
            flex-direction: column;
            align-items: flex-start;
            font-size: 15px;
            padding: 9px 5px;
        }
        .actions {
            flex-direction: column;
            gap: 8px;
            align-items: stretch;
        }
    }
</style>
</head>
<body>
<fmt:setLocale value="fr_FR" />
<div class="container">
    <h2>DETAIL OF FOOD: <c:out value="${food.name}" /></h2>

    <p class="detail"><strong>ID:</strong> <c:out value="${food.id}" /></p>
    <p class="detail"><strong>Name:</strong> <c:out value="${food.name}" /></p>
    <p class="detail"><strong>Description:</strong> <c:out value="${food.description}" /></p>
    <p class="detail"><strong>Type:</strong> <c:out value="${food.type}" /></p>
    <p class="detail"><strong>Price:</strong> <fmt:formatNumber value="${food.price}" pattern="#,##0" /> VND</div>

    <div class="actions">
      <button id="subBack" class="btn-back" onclick="history.back()">Back</button>
      <button id="subBookFood class="btn-order">Book food</button>
    </div>
</div>
</body>
</html>
