<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Combo Management</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #fafafa;
        color: #333;
        margin: 30px;
    }

    h2 {
        color: #0066cc;
        text-align: center;
        margin-bottom: 20px;
    }

    h3 {
        margin-top: 20px;
        color: #333;
    }

    .btn-add {
        background-color: #0066cc;
        color: white;
        border: none;
        text-decoration: none; 
        padding: 6px 12px;
        border-radius: 4px;
        cursor: pointer;
    }

    .btn-add:hover {
        background-color: #004d99;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
    }

    th, td {
        border: 1px solid #ccc;
        padding: 8px;
        text-align: center;
    }

    th {
        background-color: #f2f2f2;
    }

    .food-table {
        width: 100%;
        border-collapse: collapse;
    }

    .food-table th, .food-table td {
        border: 1px solid #ccc;
        padding: 6px;
        text-align: left;
    }

    .food-table th {
        background-color: #fafafa;
    }
</style>
</head>
<body>

    <h2>Combo Management</h2>
    

    <div style="text-align: right; margin-bottom: 10px;">
    	<a href="${pageContext.request.contextPath}/managementStaff/AddNewComboView.jsp"><button id="subAddNewCombo" class="btn-add">+ Create New Combo</button></a>
	</div>
    <h3>List of Combos</h3>

    <fmt:setLocale value="fr_FR" />

    <table id="tblCombo">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name Combo</th>
                <th>Foods in Combo</th>
                <th>Total Price (VND)</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
	        <c:choose>
	            <c:when test="${empty combos}">
	                <tr>
	                    <td colspan="5" style="text-align:center; color:gray;">
	                        No combo
	                    </td>
	                </tr>
	            </c:when>
	            <c:otherwise>
	                <c:forEach var="combo" items="${combos}">
                <tr>
                    <td><c:out value="${combo.id}" /></td>
                    <td><c:out value="${combo.name}" /></td>
                    <td>
                        <table class="food-table">
                            <tr>
                                <th>Food Name</th>
                                <th>Quantity</th>
                                <th>Price (VND)</th>
                            </tr>
                            <c:forEach var="detail" items="${combo.listComboDetail}">
                                <tr>
                                    <td><c:out value="${detail.food.name}" /></td>
                                    <td style="text-align:center;"><c:out value="${detail.amount}" /></td>
                                    <td style="text-align:right;">
                                        <fmt:formatNumber value="${detail.food.price}" pattern="#,##0" />
                                    </td>
                                </tr>
                            </c:forEach>
                        </table>
                    </td>
                    <td style="text-align:right; font-weight:bold;">
                        <fmt:formatNumber value="${combo.totalPrice}" pattern="#,##0" />
                    </td>
                    <td>
                        <button class="btn-add" style="padding:4px 10px;">View</button>
                    </td>
                </tr>
            </c:forEach>
	            </c:otherwise>
	        </c:choose>
        </tbody>
    </table>

</body>
</html>
