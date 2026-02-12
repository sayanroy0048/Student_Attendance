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
	
	<div class="templete-container">
		<div class="form-container">
		
  <form action="/admin/Add_Student" method="post" enctype="multipart/form-data">
    <h2 class="form-title">Student Registration</h2>
    <% String msg =(String)request.getAttribute("student_msg"); %>
    <% String StudentId =(String)request.getAttribute("StudentId"); %>
    
    
    <% if(null!=msg) { %>
    			<p style="color:red;"><%= msg %></p>
    <%} %>

    <div class="form-grid">
      <div class="form-group">
        <label class="form-label">Student Image</label>
        <input class="form-input" type="file" name="image" accept="image/*" required>
      </div>

      <div class="form-group">
        <label class="form-label">Student ID</label>
        <input class="form-input" type="text" name="sid" value="<%= StudentId %>" placeholder="Enter Student ID" readonly>
      </div>

      <div class="form-group">
        <label class="form-label">First Name</label>
        <input class="form-input" type="text" name="FirstName" placeholder="Enter First Name" required>
      </div>

      <div class="form-group">
        <label class="form-label">Last Name</label>
        <input class="form-input" type="text" name="LastName" placeholder="Enter Last Name" required>
      </div>

      <div class="form-group">
        <label class="form-label">Gender</label>
        <div class="gender-options">
          <label><input type="radio" name="gender" value="Male"> Male</label>
          <label><input type="radio" name="gender" value="Female"> Female</label>
          <label><input type="radio" name="gender" value="Other"> Other</label>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">Date of Birth</label>
        <input class="form-input" type="date" name="dob" placeholder="Enter Date" required >
      </div>

      <div class="form-group">
        <label class="form-label">Phone Number</label>
        <input class="form-input" type="tel" placeholder="+91 9876543210" name="phone" rerquired>
      </div>

      <div class="form-group">
        <label class="form-label">Father’s Name</label>
        <input class="form-input" type="text" name="FatheName" placeholder="Enter Father Name" required>
      </div>
      
     
      
       <div class="form-group">
        <label class="form-label">class</label>
		 <select id="department" class="class-section" name="class" required>
		 	<option value="">-- Select --</option>
		 	<% for(int i=1;i<=12;i++){ %>
		  		<option value="<%=i%>">CLASS <%=i %></option>
		    <% } %>
		</select>
		<label class="form-label" style="margin-top:36px;">Email</label>
		<input type="email" name="email" class="class-section" placeholder="Enter Email ID" Style="padding-left:12px;" required>   	
       </div>
       

      <div class="form-group" style="grid-column: span 2;">
        <label class="form-label">Address</label>
        <textarea placeholder="Enter the Address" class="form-textarea" rows="3" name="address" required></textarea>
      </div>

      
    </div>

    <button type="submit" class="submit-btn">Submit</button>
  </form>
</div>


	
	</div>
	<!--   <script src="${pageContext.request.contextPath}/javascript/script.js" >
    
  </script>-->
  <script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>
	
</body>
</html>