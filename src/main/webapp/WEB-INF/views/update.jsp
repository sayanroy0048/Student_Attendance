<%@page import="in.Attendance.main.Entity.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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
</style>
</head>
<body class="sidebar-navbar-body">

	<!-- include navbar and side bar  -->
	<jsp:include page="navbar.jsp" />
	<jsp:include page="sidebar.jsp" />
	
	
	
	<% Student student = (Student)request.getAttribute("student"); %>
	
	<div class="templete-container">
		<div class="form-container">
		
  <form action="/admin/update" method="post" enctype="multipart/form-data">
    <h2 class="form-title">Update Student Info</h2>
    
   
    <div class="form-grid">
      <div class="form-group">
        <label class="form-label">Student Image</label>
        <input class="form-input" type="file" name="image" accept="image/*" >
        <input type="text" name="hidden-file-name" style="display:none;" value="<%= student.getImage() %>" readonly >
      </div>

      <div class="form-group">
        <label class="form-label">Student ID</label>
        <input class="form-input" type="text" name="sid" value="<%= student.getSid() %> " placeholder="Enter Student ID" readonly>
      </div>

      <div class="form-group">
        <label class="form-label">First Name</label>
        <input class="form-input" type="text" name="FirstName" value="<%=student.getFirstName() %>" placeholder="Enter the First Name" required>
      </div>

      <div class="form-group">
        <label class="form-label">Last Name</label>
        <input class="form-input" type="text" name="LastName" value="<%=student.getLastName() %>" placeholder="Enter Last Name" required>
      </div>

      <div class="form-group">
        <label class="form-label">Gender</label>
        <div class="gender-options">
          <label><input type="radio" name="gender" value="MALE"  <%= student.getGender().equals("MALE") ? "checked":""%>> Male</label>
          <label><input type="radio" name="gender" value="FEMALE" <%= student.getGender().equals("FEMALE") ? "checked":"" %>> Female</label>
          <label><input type="radio" name="gender" value="Other"> Other</label>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">Date of Birth</label>
        <input class="form-input" type="date" name="dob" value="<%= student.getDob() %>" required >
      </div>

      <div class="form-group">
        <label class="form-label">Phone Number</label>
        <input class="form-input" type="tel" value="<%= student.getPhone() %>" placeholder="+91 9876543210" name="phone" required>
      </div>

      <div class="form-group">
        <label class="form-label">Father’s Name</label>
        <input class="form-input" type="text" name="FatheName" value="<%= student.getFatheName() %>" placeholder="Enter Father Name" required>
      </div>
      
     
      
       <div class="form-group">
        <label class="form-label">class</label>
		 <select id="department" class="class-section" name="class" required>
		 	<option value="">-- Select --</option>
		 	<% for(int i=1;i<=12;i++){ %>
		  		<option value="<%=i%>" <%= student.getStdclass() == i ? "selected":""  %>  >CLASS <%=i %></option>
		    <% } %>
		</select>
		<label class="form-label"  style="margin-top:36px;">Email</label>
		<input type="email" name="email" class="class-section" value="<%= student.getEmail() %>" placeholder="Enter Email ID" Style="padding-left:12px;" required>   	
       </div>
       

      <div class="form-group" style="grid-column: span 2;">
        <label class="form-label">Address</label>
        <textarea placeholder="Enter the Address" class="form-textarea" rows="3"  name="address" required><%= student.getAddress() %></textarea>
      </div>

      
    </div>

    <button type="submit" class="submit-btn">Update</button>
  </form>
</div>


	
	</div>
	<!--   <script src="${pageContext.request.contextPath}/javascript/script.js" >
    
  </script>-->
  <script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>
	
</body>
</html>