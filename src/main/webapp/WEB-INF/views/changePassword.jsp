<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Confirm Password</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"> 
</head>
<body class="changePassword-body">
<jsp:include page="navbar.jsp" />

	<%  String confirmPsw =(String) request.getAttribute("Password_msg"); %>

  <div class="changePassword-container">
    <h2 class="changePassword-title">Change Password</h2>
    
    <% if(null!=confirmPsw && confirmPsw.equals("Password have been successfuly changed.")){ %>
    		<p style="color:green;">**<%= confirmPsw %>**</p>
    <%} %>
    
    <% if(null!=confirmPsw && confirmPsw.equals("Due to Some Error Password not changed.")){ %>
    		<p style="color:red;">**<%= confirmPsw %>**</p>
    <%} %>
    

    <form onsubmit="return checkpassword()" action="/change_password" method="post" name="form">
      <label for="password" class="changePassword-label">New Password</label>
      <input type="password" id="new_password" name="new_password" class="changePassword-input" required>

      <label for="confirm" class="changePassword-label">Confirm Password</label>
      <input type="password" id="confirm" name="confirm" class="changePassword-input" required>
      
      <span id="span-changePassword"></span>

      <button type="submit" class="changePassword-button">Submit</button>
    </form>
  </div>
  
  
  <script src="${pageContext.request.contextPath}/javascript/script.js" >
    		
    </script>
  
  
  
  
  

</body>
</html>