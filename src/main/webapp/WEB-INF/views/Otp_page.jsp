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
<body class="body-otp">

	<%String otp_msg=(String) request.getAttribute("OTP_msg"); %>
	
	<div class="form-container-otp">
		<form action="/otp" method="post">
			<h2 class="h2-otp">Enter Code to Verify</h2>
			
			<% if(null!=otp_msg){ %>
				
				<p style="color: red ;"><%= otp_msg %> | <a href="/forgot_password">Re-send OTP</a></p>
				
			<% } %>
		    <input class="input-otp" type="text" id="codeInput" name="otp" placeholder="Enter code here">
		    <br>
		    <button class="button-otp" onclick="verifyCode()">Verify</button>
		</form>
	    
  </div>
</body>
</html>