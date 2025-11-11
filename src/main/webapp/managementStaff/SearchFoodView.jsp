<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Food</title>

<style>
    body {
        font-family: Arial, sans-serif;
        margin: 40px;
        background-color: #f8f9fa;
    }

    h2, h3 {
        color: #007bff;
        text-align: center;
    }

    form {
        margin-bottom: 20px;
    }

    label {
        font-weight: bold;
        margin-right: 10px;
    }

    input[type="text"] {
        padding: 6px 10px;
        width: 250px;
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
    }

    button:hover {
        background-color: #0056b3;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
        margin-top: 15px;
    }
    
    select {
    padding: 7px 12px;
    border: 1px solid #ccc;
    border-radius: 4px;
    font-size: 15px;
    background: #fff;
    color: #222;
    margin-top: 8px;
    margin-bottom: 12px;
	}
	select:focus {
	    border-color: #007bff;
	    outline: none;
	}
    

    th, td {
        border: 1px solid #ddd;
        padding: 8px;
        text-align: center;
    }

    th {
        background-color: #f1f1f1;
        font-weight: bold;
    }

    .btn-select {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 5px 10px;
        border-radius: 4px;
        cursor: pointer;
    }
    
    .btn-select:hover {
        background-color: #218838;
    }

</style>

</head>
<body>
	<h2>SEARCH FOOD</h2>
	
    <div>
	    <form action="${pageContext.request.contextPath}/listfoods?name=${name}&type=${type}" method="get">
	    	<input type="hidden" name="role" value = "manager" /> 
	        <label for="name">Search food's name:</label>
	        <input id="inSearch" type="text" id="search" name="name" placeholder="Nhập tên món...">
	        <br/><label>Filter by type:</label><br/>
	        <select id="inType" name="type">
	        	<option value="">None</option>
		        <c:forEach var="type" items="${types}">
	  				<option value="${type}"><c:out value="${type}" /></option>
				</c:forEach>
			</select>
        	<br/>
        	<button id="subSearch" type="submit">Search</button>
	    </form>
    </div>

    <!-- Danh sách món ăn hệ thống -->
    <h3>Food List</h3>
    <fmt:setLocale value="fr_FR" />
    <table id="tblFood" border="1" cellpadding="5" style="text-align: center">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Type</th>
                <th>Price</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
	        <c:choose>
	            <c:when test="${empty listFoods}">
	                <tr>
	                    <td colspan="5" style="text-align:center; color:gray;">
	                        No food selected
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
								<form action="<%= request.getContextPath() %>/selectedfood" method="post">
							        <input type="hidden" name="id" value="${food.id}">
							        <input type="hidden" name="name" value="${food.name}">
							        <input type="hidden" name="type" value="${food.type}">
							        <input type="hidden" name="description" value="${food.description}"/>
							        <input type="hidden" name="price" value="${food.price}">
							        <button id="subChooseFood" type="submit" class="btn-select">Choose</button>
							    </form>
						    </td>
						</tr>
					</c:forEach>
	        	</c:otherwise>
	         </c:choose>
        </tbody>
    </table>
</body>
</html>
