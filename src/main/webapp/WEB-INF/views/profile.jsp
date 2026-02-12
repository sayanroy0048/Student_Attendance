<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details Page</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>
    /* Scoped CSS for the Profile Card Only */
    .profile-wrapper {
        display: flex;
        justify-content: center;
        align-items: flex-start; /* Aligns to top with some padding */
        padding-top: 40px;
        width: 100%;
    }

    .profile-card {
        background: white;
        width: 850px;
        display: flex;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        border-radius: 12px;
        overflow: hidden;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    /* Left Side: Image & Stats */
    .profile-left {
        background: linear-gradient(135deg, #007bff, #0056b3);
        color: white;
        width: 35%;
        padding: 40px 20px;
        text-align: center;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .profile-img {
        width: 140px;
        height: 140px;
        border-radius: 50%;
        object-fit: cover;
        border: 4px solid rgba(255,255,255,0.3);
        margin-bottom: 20px;
        background-color: #fff;
    }

    .student-id {
        font-size: 1.1rem;
        background: rgba(0,0,0,0.2);
        padding: 5px 15px;
        border-radius: 20px;
        margin-bottom: 25px;
        letter-spacing: 1px;
    }

    .attendance-box {
        background: white;
        color: #333;
        padding: 15px;
        border-radius: 8px;
        width: 85%;
        margin-top: auto; 
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }
    
    .attendance-count {
        font-size: 2.2rem;
        font-weight: bold;
        color: #007bff;
        display: block;
        line-height: 1.2;
    }

    /* Right Side: Details */
    .profile-right {
        width: 65%;
        padding: 40px;
        background-color: #fff;
    }

    .header {
        border-bottom: 2px solid #f0f0f0;
        padding-bottom: 15px;
        margin-bottom: 25px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .header h2 {
        margin: 0;
        color: #333;
        font-size: 1.8rem;
    }

    .info-grid {
        display: grid;
        grid-template-columns: 1fr 1fr; 
        gap: 25px;
    }

    .info-item label {
        display: block;
        font-weight: 600;
        color: #888;
        font-size: 0.85rem;
        text-transform: uppercase;
        margin-bottom: 5px;
    }

    .info-item span {
        font-size: 1.05rem;
        color: #222;
        font-weight: 500;
        border-bottom: 1px dashed #eee;
        display: block;
        padding-bottom: 3px;
    }
    
    .full-width {
        grid-column: 1 / -1; 
    }

    .btn-back {
        text-decoration: none;
        background: #6c757d;
        color: white;
        padding: 8px 18px;
        border-radius: 4px;
        font-size: 0.9rem;
        transition: background 0.3s;
    }
    .btn-back:hover {
        background: #5a6268;
    }
</style>

</head>
<body class="sidebar-navbar-body">

    <jsp:include page="navbar.jsp" />
	<jsp:include page="sidebar.jsp" />
	
	<div class="templete-container">
		
        <div class="profile-wrapper">
            
            <div class="profile-card">
                <div class="profile-left">
                    <img src="${pageContext.request.contextPath}/image/${std.image}" alt="Profile" class="profile-img" onerror="this.src='https://via.placeholder.com/150?text=No+Img'">
                    
                    <div class="student-id">${std.sid}</div>
                    
                    <div class="attendance-box">
                        <div style="font-size: 0.85rem; text-transform: uppercase; color:#666; margin-bottom:5px;">Total Present</div>
                        <span class="attendance-count">${count}</span>
                    </div>
                </div>

                <div class="profile-right">
                    <div class="header">
                        <h2>${std.firstName} ${std.lastName}</h2>
                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn-back">
                            <i class="fa fa-arrow-left"></i> Back
                        </a>
                    </div>

                    <div class="info-grid">
                        <div class="info-item">
                            <label>Class</label>
                            <span>${std.stdclass}</span>
                        </div>
                        <div class="info-item">
                            <label>Gender</label>
                            <span>${std.gender}</span>
                        </div>

                        <div class="info-item">
                            <label>Date of Birth</label>
                            <span>${std.dob}</span>
                        </div>
                        <div class="info-item">
                            <label>Father's Name</label>
                            <span>${std.fatheName}</span>
                        </div>

                        <div class="info-item">
                            <label>Phone</label>
                            <span>${std.phone}</span>
                        </div>
                        <div class="info-item">
                            <label>Email</label>
                            <span>${std.email}</span>
                        </div>

                        <div class="info-item full-width">
                            <label>Address</label>
                            <span>${std.address}</span>
                        </div>
                    </div>
                </div> </div> </div> </div>
                               <script src="${pageContext.request.contextPath}/javascript/script.js">
  
</script>
                 </body>
                
 
</html>