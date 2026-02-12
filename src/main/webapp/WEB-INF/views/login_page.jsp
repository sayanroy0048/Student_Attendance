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
<body class="body">
	<div class="login-container">
        <h1 class="h1">Login</h1>
        <p class="subtitle">Please enter your credentials to continue.</p>

        <!-- NOTE: For your Spring project, the 'action' should be the login processing URL (usually '/login') -->
        <form action="/login_p" method="POST">
            
            <div class="form-group">
                <label for="username">Email</label>
                <!-- For Spring Security, the name MUST be 'username' -->
                <input class="username" type="text" id="username" name="username" >
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <!-- For Spring Security, the name MUST be 'password' -->
                <input class="password" type="password" id="password" name="password" >
            </div>

            <button class="button" type="submit">Login</button>
        </form>

        <div class="links">
            <a href="/forgot_password">Forgot Password?</a> |
            <a href="/sign_up">SignUp</a>
        </div>
    </div>
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous">
		</script>
</body>
</html>