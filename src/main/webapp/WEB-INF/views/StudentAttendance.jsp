<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<title>Add Student</title>
<style>
	.templete-container{
		    box-shadow: -2px 0px 7px 0px rgba(0, 0, 0, 1.08);
    box-shadow: 1px -1px 18px 0.1;
    margin-top: 64px;
    margin-left: 226px;
    margin-right: 10px;
    min-height: 619px;
    width: 84%;
    border: none;
	
	}
	#std{
		max-width: 1203px !important ;
		margin-left: 0px !important;
	}
	#status{
		background: red;
    height: 39px;
    display: inline flex;
    width: 117px;
    justify-content: center;
    align-items: center;
    border-radius: 42px;
    color: white;
	}
</style>
</head>
<body class="sidebar-navbar-body">

	<% List<Map<String,Object>> list =(List<Map<String,Object>>)request.getAttribute("list"); %>
	<!-- include navbar and side bar  -->
	<jsp:include page="navbar.jsp" />
	<jsp:include page="sidebar.jsp" />
	
	<div class="templete-container">
	
		<div class="student-table-container">
				<div class="student-table-wrapper" id="std">
						    <table class="student-table" >	
						    		<thead>
						        <tr>
						          
						          
						          <th>IMAGE</th>
						          <th>Student ID</th>
						          <th>DATE</th>
						          <th>First Name</th>
						          <th>CLASS</th>
						          <th>TIME</th>
						          <th>STATUS</th>
						          <th>ATTTENDANCE</th>
						          <th>Action</th>
						        </tr>
						      </thead>
						      <tbody>
						      <% for(Map<String,Object> row :list){%>
						      
						      <tr>
						       <td><img src="${pageContext.request.contextPath}/image/<%=row.get("image") %>" alt="Student" class="student-img"></td>
						      	<td><%=row.get("sid") %></td>
						      	<td><%=row.get("date") %></td>
						      	<td><%=row.get("first_name") %></td>
						      	<td><%=row.get("stdclass") %></td>
						      	<td><%=row.get("time") %></td>
						      	<td style="max-width:50px;"><div id="status"  style="background:<%= (row.get("attendance").equals("present")) ? (row.get("status").equals("LATE")) ? "red":"green" :"none"  %>;"><%= row.get("status") %></div></td>
						      	<td><div  style="color:<%= (row.get("attendance").equals("present")) ? "green":"red"  %>;"> <%=row.get("attendance").toString().toUpperCase() %> </div></td>
						      	<td>
						      	<form action="/admin/studentattdelete" method="post">
						      	<input style="display:none;" type="text" name="hidden-sid" value=<%= row.get("sid").toString() %> readonly>
						      	<input style="display:none;" type="text" name="hidden-date" value=<%= row.get("date").toString() %> readonly>
						      		<button name="action" value="delete">Delete</button>
						      	</form>
						      	
						      	
						      	</td>
						      </tr>
						      
						      <%} %>
						      
						      </tbody>
						    	
						    </table>
				</div>
		</div>
	
	</div>
	
	
	
	
	
	
	
	
	
	<script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>
	
</body>
</html>