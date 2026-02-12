<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body >

	<%@include file = "navbar.jsp" %>

	<!-- import the Wrong_Email Attribute from the Model  -->
	<% String email_msg = (String) request.getAttribute("Wrong_Email"); %>
	
	
	<div class="mail-verification-div">
		<form action="/forgot_password" method="post" name ="form" class="email-form" onsubmit="return emailCheck()">
		    <h2 class="h2-mail-vericiation">Email Verification</h2>
		    <div class="div-email-verification-input-box">
		    <% if (null!=email_msg) { %>
				
				<p style="color:red;">**<%= email_msg  %>**</p>
			
			<%}%>
		    	<label for="email">Email</label>
		    	<input class="input-mail-verification" type="text" placeholder="Enter your email" name="email" >
		    	<span id="span"></span>
		    </div>
		    
		    <div class="div-mail-verification">
		    	
		    	<button type="submit" class="btn-mail-verification">Submit</button>
		    </div>
    
  		</form>
	</div>

  

  <script src="${pageContext.request.contextPath}/javascript/script.js" >
    
  </script>

</body>
</html>