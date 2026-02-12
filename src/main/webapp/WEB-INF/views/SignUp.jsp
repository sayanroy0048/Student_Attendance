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
<body class="sidebar-navbar-body">

		<!-- Including navbar -->
		<%@include file = "navbar.jsp" %>
<div class="mail-verification-div">
		<div class="login-container">
        <h1 class="h1">Sign Up</h1>
        
        <% String msg =(String) request.getAttribute("msg"); %>
        
        <% if(msg!=null){	%>
        		<p class="subtitle"><%= msg %></p>
     	<%}%>
        

        <!-- NOTE: For your Spring project, the 'action' should be the login processing URL (usually '/login') -->
        
        <form name="form" action="/save" method="POST" onsubmit="return emailCheck();">
            
            <div class="form-group">
                <label for="username">Email</label>
                <!-- For Spring Security, the name MUST be 'username' -->
                <input class="username" type="text" id="username" name="username" required >
                <span id="span"></span>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <!-- For Spring Security, the name MUST be 'password' -->
                <input class="password" type="password" id="password" name="password" required>
            </div>

            <button class="button" type="submit">Sign Up</button>
        </form>
		  

    </div>
 </div>
    
    
    <script src="${pageContext.request.contextPath}/javascript/script.js" >
    		
    </script>
    
    
    
    
    
</body>
</html>