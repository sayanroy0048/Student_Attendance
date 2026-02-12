<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

	
<div class="sidebar">
    <a href="/admin/dashboard"><i class="fa-solid fa-grip sidebar-icon"></i> Dashboard</a>
    <div>
       <a href="#" onclick="toogleStudent()"><i class="fa-solid fa-user-group sidebar-icon"></i> Students <span>></span></a>
      <div class="side-bar-student-details">
          <ul>
            <a href="/admin/AddStudent"><li><i class="fa-solid fa-plus sidebar-icon"></i>Add Student</li></a>
            <a href="/admin/StudentDetails"><li> <i class="fa-solid fa-display sidebar-icon"></i>Display Details</li></a>
          </ul>
        </div>

    </div>
   
    
    

    <a href="/admin/attendacePage" ><i class="fa-solid fa-calendar-days sidebar-icon"></i> Attendance</a>
    
    
  </div>
       

  
  
  