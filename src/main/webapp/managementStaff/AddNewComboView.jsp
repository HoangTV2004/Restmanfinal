<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create New Combo</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8f9fa;
        margin: 30px 60px;
    }

    h2 {
        text-align: center;
        color: #007bff;
    }

    h3 {
        color: #333;
        margin-top: 25px;
    }

    label {
        display: inline-block;
        width: 160px;
        margin-top: 8px;
        font-weight: bold;
    }

    input[type="text"], input[type="number"], textarea {
        padding: 6px;
        border: 1px solid #ccc;
        border-radius: 3px;
        width: 300px;
    }

    textarea {
        resize: vertical;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
        background: white;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 8px;
        text-align: center;
    }

    th {
        background-color: #f2f2f2;
        color: #333;
    }

    /* Button styles */
    button, .btn {
        padding: 6px 12px;
        border: none;
        border-radius: 3px;
        font-weight: bold;
        color: white;
        cursor: pointer;
    }

    .btn-add, .btn-create {
        background-color: #007bff;
    }

    .btn-add:hover, .btn-create:hover {
        background-color: #0056b3;
    }

    .btn-cancel {
        background-color: #dc3545;
    }

    .btn-cancel:hover {
        background-color: #b52a37;
    }

    .btn-group {
        margin-top: 20px;
    }

    a {
        text-decoration: none;
    }

    .top-bar {
        text-align: right;
        margin-bottom: 20px;
    }

    .top-bar a {
        background-color: #007bff;
        color: white;
        padding: 8px 15px;
        border-radius: 3px;
        font-weight: bold;
    }

    .top-bar a:hover {
        background-color: #0056b3;
    }

</style>
</head>
<body>

    <%
        session.setAttribute("role", "manager");
    %>


    <h2>Create New Combo</h2>
		<c:if test="${param.msg == 'success'}">
		    <div id="toast" style="position: flex; top: 30px; right: 30px; z-index: 9999; min-width: 220px;
		         background: #e0ffe0; color: #257900; padding: 14px 22px; border-radius: 6px;text-align: center;
		         box-shadow: 0 2px 10px rgba(0,0,0,0.09); font-weight: 600;">
		        Combo created successfully!
		    </div>
		    <script>
			    setTimeout(function(){
		            var toast = document.getElementById('toast');
		            if(toast) toast.style.display = 'none';
		            if (window.history.replaceState) {
		                let url = new URL(window.location.href);
		                url.searchParams.delete('msg');
		                window.history.replaceState({}, document.title, url.pathname + url.search);
		            }
		        }, 2000);
		    </script>
		</c:if>
	    <c:if test="${param.msg == 'failConnection'}">
	        <div style="margin: 10px auto; max-width: 500px; padding: 14px 18px; background: #ffd6d6; color: #c00; border-radius: 5px; text-align: center; font-weight: bold; box-shadow: 0 1px 3px rgba(0,0,0,0.05);">
	            Failed to create combo! Please check system connection.
	        </div>
	    </c:if>
	    <c:if test="${param.msg == 'failSQL'}">
	        <div style="margin: 10px auto; max-width: 500px; padding: 14px 18px; background: #ffd6d6; color: #c00; border-radius: 5px; text-align: center; font-weight: bold; box-shadow: 0 1px 3px rgba(0,0,0,0.05);">
	            Failed to create combo! Please check your information.
	        </div>
	    </c:if>
	        <c:if test="${param.msg == 'noFood'}">
	        <div style="margin: 10px auto; max-width: 500px; padding: 14px 18px; background: #ffd6d6; color: #c00; border-radius: 5px; text-align: center; font-weight: bold; box-shadow: 0 1px 3px rgba(0,0,0,0.05);">
	            Errorr! Please select foods for combo.
	        </div>
	    </c:if>

	
	
	<form action="${pageContext.request.contextPath}/combo" method="post">
	    <label for="comboName">Name Combo *:</label>
	    <input type="text" id="comboName" name="comboName" placeholder="Nhập tên combo" required><br/><br/>
	
	    <label for="description">Description:</label>
	    <textarea id="description" name="description" placeholder="Nhập mô tả cho combo" rows="3"></textarea><br/><br/>
	
	    <label for="price">Total Price *:</label>
	    <input type="number" id="price" name="price" placeholder="Nhập giá cho combo" required min="0"><br/><br/>
	
	    <h3>Selected Food</h3>
	<fmt:setLocale value="fr_FR" />
	<table id="selectedFoods">
	    <thead>
	        <tr>
	            <th>ID</th>
	            <th>Food Name</th>
	            <th>Type</th>
	            <th>Price (VND)</th>
	            <th>Amount</th>
	        </tr>
	    </thead>
	    <tbody>
	        <c:choose>
	            <c:when test="${empty listselectedfoods}">
	                <tr>
	                    <td colspan="5" style="text-align:center; color:gray;">
	                        No food selected
	                    </td>
	                </tr>
	            </c:when>
	            <c:otherwise>
	                <c:forEach var="food" items="${listselectedfoods}">
	                    <tr>
	                        <td><c:out value="${food.id}" /></td>
	                        <td><c:out value="${food.name}" /></td>
	                        <td><c:out value="${food.type}" /></td>
	                        <td><fmt:formatNumber value="${food.price}" pattern="#,##0" /></td>
	                        <td>
	                            <input type="hidden" name="id[]" value="${food.id}"/>
	                            <input type="number" name="amount[]" min="1" style="width: 60px;">
	                        </td>
	                    </tr>
	                </c:forEach>
	            </c:otherwise>
	        </c:choose>
	    </tbody>
	</table>


    <div style="margin-top: 15px;">
        <a href="/Restman/listfoods" class="btn btn-add">Search Food</a>
    </div>

    <div class="btn-group">
        <button type="button" class="btn btn-cancel"
        onclick="window.location.href='${pageContext.request.contextPath}/combo'">
		    Cancel
		</button>

        <button type="submit" class="btn btn-create">Create</button>
    </div>
</form>

</body>
</html>