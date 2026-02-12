<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<title>Attendance</title>
<style>
	#teacher-table{
		height: 262px;
	    width: 449px;
	    border: 1px solid;
	    box-shadow: 0 0 3px 0;
	    font-size:31px;
	    margin-right:129px;
	}
	
	#teacher-table button{
	    margin-top: 162px;
	    height: 50px;
	    width: 443px;
	    font-size: 20px;
	    background: green;
	    color: white;
	    border: none;
	}
	#teacher-table button:hover{
		cursor:pointer;
		background:red;
	}
	#student-table{
		height: 262px;
	    width: 449px;
	    border: 1px solid;
	    box-shadow: 0 0 3px 0;
	    font-size:31px;
	}
	
	#student-table button{
	    margin-top: 162px;
	    height: 50px;
	    width: 443px;
	    font-size: 20px;
	    background: orange;
	    color: white;
	    border: none;
	}
	#student-table button:hover{
		background:blue;
		cursor:pointer;
	}
</style>
</head>
<body class="sidebar-navbar-body">

			<!-- include navbar and side bar  -->
			<jsp:include page="navbar.jsp" />
			<jsp:include page="sidebar.jsp" />
			
			<div class="templete-container">
			
			<form action="/admin/studentAttendanceDetails" method="post">
			
				<table id="teacher-table">
					<thead>
						<tr>
							<th>STUDENT ATTENDANCE</th>
						</tr>
					</thead>
					<tbody>
						<tr>
						<td>
							
							<button name="attendance_check" value="studentAttendance">Student Attendance</button>
						</td>	
						</tr>
					</tbody>
				</table>
			</form>
			
			
			<script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>

</body>
</html>