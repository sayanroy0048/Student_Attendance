<%@page import="in.Attendance.main.Entity.Student"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details Page</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

</head>
<body>
<% List<List<Student>> allStudent =(List<List<Student>>)request.getAttribute("allStudents"); %>
<% Student studentById = (Student) request.getAttribute("StudentDetailsById"); %>
<% List<Student> allStudentByName = (List<Student>) request.getAttribute("allStudentByName"); %>

	<!-- Importing navbar and side bar -->
	<jsp:include page="navbar.jsp" />
	<jsp:include page="sidebar.jsp" />
	
	
<div class="dualFormContainer">

  <!-- Roll Input + Button -->
  <form action="/admin/studentDetailsById" method="POST" class="formGroup">
    <label for="roll">Roll:</label>
    <input type="text" id="roll" name="search-input-box" placeholder="Enter Roll No">
    <button name="search-btn" value="search-by-sid" type="submit">Submit</button>
  </form>

  <!-- Name Input + Button -->
  <form action="/admin/studentDetailsById" method="post" class="formGroup">
    <label for="fname">First Name:</label>
    <input type="text" id="fname" name="search-input-box" placeholder="Enter First Name">
    <button name="search-btn" value="search-by-name" type="submit">Submit</button>
  </form>

</div>

<div class="student-table-container">
  <h2>Student Details</h2>
  
  	<% if(null!=allStudent){ %>
  		
		  	<%	int clss = 0; %>
		<%  for(List<Student> students : allStudent){ %>
		  		
			  		<div class="class-div-tag">CLASS <%=++clss%></div>
			  		 <div class="student-table-wrapper">
						    <table class="student-table" style="width:151%  !important;">
						      <thead>
						        <tr>
						          <th>Image</th>
						          <th>Student ID</th>
						          <th>First Name</th>
						          <th>Last Name</th>
						          <th>Class</th>
						          <th>Gender</th>
						          <th>DOB</th>
						          <th>Email</th>
						          <th>Phone No</th>
						          <th>Father's Name</th>
						          <th>Address</th>
						          <th>Action</th>
						        </tr>
						      </thead>
		  						<tbody>
		  		<% 	for(Student student : students){ %>
		  				
		  		
		       		
		          <tr>
		            <td><img src="${pageContext.request.contextPath}/image/<%=student.getImage() %>" alt="Student" class="student-img"></td>
		            <td><%=student.getSid() %></td>
		            <td><%= student.getFirstName() %></td>
		            <td><%= student.getLastName()%></td>
		            <td><%= student.getStdclass() %></td>
		            <td><%= student.getGender() %></td>
		            <td><%= student.getDob() %></td>
		            <td><%= student.getEmail() %></td>
		            <td><%= student.getPhone() %></td>
		            <td><%= student.getFatheName() %></td>
		            <td><%= student.getAddress() %></td>
		            <td>
		            		<form action="/admin/detele-update" method="post" style="display:inline ;">
			            		<input style="display:none;" type="text" name="hidden-sid" value=<%= student.getSid()%> readonly>
			                <button type="submit" name="action" value="update" class="btn-view">Update</button>
			                <button type="submit" name="action" value="delete" class="btn-delete">Delete</button>
		                </form>
		                <form action="/admin/attendance" method="post" style="display:inline ;">
		                		<input style="display:none;" type="text" name="sid" value=<%= student.getSid()%> readonly>
		                		<button type="submit" name="attendance" value="present" class="btn-view" style="background:#0ad88a !important;">Present</button>
			                <button type="submit" name="attendance" value="Absent"  class="btn-view" style="background:orange !important;">Absent</button>  
		                </form>
		                <form action="/admin/studentProfile" method="post" style="display:inline ;">
		                		<input style="display:none;" type="text" name="sid" value=<%= student.getSid()%> readonly>
		               		<button type="submit" name="profile" class="btn-view">Profile</button>
		                </form>
		            </td>
		          </tr>
		   
		      
		  				
		  			<% } %>
				  	   </tbody>
				  	   </table>
				  	   </div>
		 <% } %>
  		
  	<% } else if(null!=studentById){ %>
  					<div class="student-table-wrapper">
				    <table class="student-table">
				      <thead>
				        <tr>
				          <th>Image</th>
				          <th>Student ID</th>
				          <th>First Name</th>
				          <th>Last Name</th>
				          <th>Class</th>
				          <th>Gender</th>
				          <th>DOB</th>
				          <th>Email</th>
				          <th>Phone No</th>
				          <th>Father's Name</th>
				          <th>Address</th>
				          <th>Action</th>
				        </tr>
				      </thead>
	  		<tbody>
	  			<tr>
	            <td><img src="${pageContext.request.contextPath}/image/<%=studentById.getImage() %>" alt="Student" class="student-img"></td>
	            <td><%= studentById.getSid() %></td>
	            <td><%= studentById.getFirstName() %></td>
	            <td><%= studentById.getLastName() %></td>
	            <td><%= studentById.getStdclass() %></td>
	            <td><%= studentById.getGender() %></td>
	            <td><%= studentById.getDob() %></td>
	            <td><%= studentById.getEmail() %></td>
	            <td><%= studentById.getPhone() %></td>
	            <td><%= studentById.getFatheName() %></td>
	            <td><%= studentById.getAddress() %></td>
	            <td>
	            		<form action="/admin/detele-update" method="post" style="display:inline ;">
		            		<input style="display:none;" type="text" name="hidden-sid" value=<%= studentById.getSid()%> readonly>
		                <button type="submit" name="action" value="view" class="btn-view">Update</button>
		                <button type="submit" name="action" value="delete" class="btn-delete">Delete</button>
	                </form>
	                <form action="/admin/attendance" method="post" style="display:inline ;">
	                			<input style="display:none;" type="text" name="sid" value=<%= studentById.getSid()%> readonly>
		                		<button type="submit" name="attendance" value="present" class="btn-view" style="background:#0ad88a !important;">Present</button>
			                <button type="submit" name="attendance" value="Absent" class="btn-view" style="background:orange !important;">Absent</button>  
		                </form>
		                <form action="/admin/studentProfile" method="post" style="display:inline ;">
		                		<input style="display:none;" type="text" name="sid" value=<%= studentById.getSid()%> readonly>
		               		<button type="submit" name="profile" class="btn-view">Profile</button>
		                </form>
	            </td>
	          </tr>
	     </tbody>
  	   </table>
  	   </div>
  		
  	
  	<%}else if(null != allStudentByName && !allStudentByName.isEmpty()){%>

	 	  	     <div class="student-table-wrapper">
							    <table class="student-table">
							      <thead>
							        <tr>
							          <th>Image</th>
							          <th>Student ID</th>
							          <th>First Name</th>
							          <th>Last Name</th>
							          <th>Class</th>
							          <th>Gender</th>
							          <th>DOB</th>
							          <th>Email</th>
							          <th>Phone No</th>
							          <th>Father's Name</th>
							          <th>Address</th>
							          <th>Action</th>
							        </tr>
							      </thead>
				  		<tbody>
  
 		 <% for(Student Std : allStudentByName){ %>
  	
  	
	  			<tr>
	            <td><img src="${pageContext.request.contextPath}/image/<%=Std.getImage() %>" alt="Student" class="student-img"></td>
	            <td><%=Std.getSid() %></td>
	            <td><%= Std.getFirstName() %></td>
	            <td><%= Std.getLastName() %></td>
	            <td><%= Std.getStdclass() %></td>
	            <td><%= Std.getGender() %></td>
	            <td><%= Std.getDob() %></td>
	            <td><%= Std.getEmail() %></td>
	            <td><%= Std.getPhone() %></td>
	            <td><%= Std.getFatheName() %></td>
	            <td><%= Std.getAddress() %></td>
	            <td>
	            		<form action="/admin/detele-update" method="post" style="display:inline ;">
		            		<input style="display:none;" type="text" name="hidden-sid" value=<%= Std.getSid()%> readonly>
		                <button type="submit" name="action" value="view" class="btn-view">Update</button>
		                <button type="submit" name="action" value="delete" class="btn-delete">Delete</button>
	                </form>
	                <form action="/admin/attendance" method="post" style="display:inline ;">
	                			<input style="display:none;" type="text" name="sid" value=<%= Std.getSid()%> readonly>
		                		<button type="submit" name="attendance" value="present" class="btn-view" style="background:#0ad88a !important;">Present</button>
			                <button type="submit" name="attendance" value="Absent" class="btn-view" style="background:orange !important;">Absent</button>  
		                </form>
		                <form action="/admin/studentProfile" method="post" style="display:inline ;">
		                		<input style="display:none;" type="text" name="sid" value=<%= Std.getSid()%> readonly>
		               		<button type="submit" name="profile" class="btn-view">Profile</button>
		                </form>
	            </td>
	    
  		
  			<% } %>
  	      </tr>
	     </tbody>
  	   </table>
  	   
  	<% }else{%>
  			<p style="display: flex;
			    justify-content: center;
			    align-items: center;
			    margin-left: 198px;
			    color:red;">**THERE IS NO DATA**</p>	
  			</div>
  	  	
  	  <%  }%>
  	
  	

</div>
<script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>
</body>
</html>
