<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HOMEPAGE</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8f9fa;
        margin: 40px;
    }

    h2 {
        text-align: center;
        color: #007bff;
        margin-bottom: 20px;
    }

    form {
        text-align: center;
        margin-bottom: 20px;
    }

    input[type="text"] {
        padding: 6px 10px;
        width: 300px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    button {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 6px 12px;
        border-radius: 4px;
        cursor: pointer;
        font-weight: bold;
    }

    button:hover {
        background-color: #0056b3;
    }

    h3 {
        color: #333;
        margin-bottom: 10px;
    }

    table {
        border-collapse: collapse;
        width: 100%;
        background-color: #fff;
        box-shadow: 0 0 5px rgba(0,0,0,0.1);
    }

    th, td {
        border: 1px solid #ddd;
        padding: 8px;
        text-align: center;
    }

    th {
        background-color: #f2f2f2;
        color: #333;
        font-weight: bold;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #eef5ff;
    }

    .btn-select {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
    }

    .btn-select:hover {
        background-color: #0056b3;
    }

    .pagination {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 6px;
        margin-top: 20px;
        flex-wrap: wrap;
    }

    .pagination a {
        color: #007bff;
        border: 1px solid #007bff;
        padding: 6px 12px;
        text-decoration: none;
        border-radius: 4px;
        transition: all 0.2s ease;
    }

    .pagination a:hover {
        background-color: #007bff;
        color: white;
    }

    .pagination a.active {
        background-color: #007bff;
        color: white;
        cursor: default;
    }

    .pagination span {
        color: gray;
        padding: 0 4px;
    }
</style>
</head>

<%
    // ⚙️ Gán role vào session để test
    session.setAttribute("role", "customer");
%>

<body>
    <h2>SEARCH FOOD</h2>

    <form action="${pageContext.request.contextPath}/listfoods?name=${name}&type=${type}" method="get"> 
        <label for="inSearch">Name of food: </label>
        <input id="inSearch" type="text" name="name" placeholder="Please enter food's name you want to find" />
        <button id="subSearch" type="submit">Search</button>
    </form>

    <div>
        <h3>List of Food</h3>
        <fmt:setLocale value="fr_FR" />
        <table id="tblFoods">
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Type</th>
            <th>Price(VND)</th>
            <th>Action</th>
          </tr>
          <c:choose>
            <c:when test="${empty listFoods}">
                <tr>
                    <td colspan="5" style="text-align:center; color:gray;">
                        No foods
                    </td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="food" items="${listFoods}">
                    <tr>
                        <td><c:out value="${food.id}" /></td>
                        <td><c:out value="${food.name}" /></td>
                        <td><c:out value="${food.type}" /></td>
                        <td><fmt:formatNumber value="${food.price}" pattern="#,##0" /></td>
                        <td>
                            <form action="<%= request.getContextPath() %>/fooddetail" method="post">
                                <input type="hidden" name="id" value="${food.id}">
                                <input type="hidden" name="name" value="${food.name}">
                                <input type="hidden" name="type" value="${food.type}">
                                <input type="hidden" name="description" value="${food.description}"/>
                                <input type="hidden" name="price" value="${food.price}">
                                <button id="subSearch" type="submit" class="btn-select">Detail</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
          </c:choose>
        </table>
    </div>
	</body>
</html>
