<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body class="sidebar-navbar-body" >

	<!-- javascript is used in the html page that'why the html page is dynamic page so to include dynamic
		html page <%%> is not use instead of that the correct form is shown in below 
	 -->
	<jsp:include page="navbar.jsp" />
	<jsp:include page="sidebar.jsp" />
	

	<div class="main-content">
    <h2>Welcome, Admin</h2>
    <p>Here is an overview of the attendance system.</p>

    <div class="card-container">
      <div class="card">
        <h3>Total Students</h3>
        <p>${count}</p>
      </div>

      <div class="card">
        <h3>Today’s Attendance</h3>
        <p>${countToday}</p>
      </div>

      <div class="card">
        <h3>Absent Students</h3>
        <p>${count - countToday}</p>
      </div>

      <div class="card">
        <h3>Today's Report</h3>
        <p>${((count - countToday)*100)/count}%</p>
      </div>
    </div>

    <footer>
      © 2025 Attendance System | Developed by Sudipta Roy
    </footer>
  </div>
  
    
  <script src="${pageContext.request.contextPath}/javascript/script.js" defer >
  let teacher =  document.querySelector(".side-bar-teacher-details")
  let student = document.querySelector(".side-bar-student-details")

  let toogleTeachers = ()=>{
  			 teacher.classList.toggle("indisplay")
  	}

  	let toogleStudent= ()=>{
  			   student.classList.toggle("indisplay")
  	}	
  </script>
  
</body>
</html>