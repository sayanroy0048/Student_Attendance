<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<title>Attendance Message</title>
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
</style>
<title>Insert title here</title>
</head>
<body class="sidebar-navbar-body">

	<% String msg = (String) request.getAttribute("msg");%>
	
	<!-- include navbar and side bar  -->
	<jsp:include page="navbar.jsp" />
	<jsp:include page="sidebar.jsp" />
	<div class="templete-container">
	
			<div style="color:red ; font-size:30px;">**<%= msg %>**</div>
	
	</div>
	
	
	
	
	
	
	 <script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>
</body>
</html>