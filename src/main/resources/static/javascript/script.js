//valid mail checking login using Regex(Regular Expression).
function emailCheck(){
    			var x = document.form.username.value;
    			console.log(x);
    			
    			var regex = /^([a-zA-Z0-9\.-]+)@([a-zA-Z0-9-]+).([a-z]{2,8})(.[a-z]{2,8})?$/;

    	  		if(regex.test(x)){
    	  			document.getElementById("span").innerHTML="valid";
    	  			document.getElementById("span").style.color="green";
    	  		}else{
    	  			document.getElementById("span").innerHTML="**Invalid Email format**";
    	  			document.getElementById("span").style.color="red";
    	  			return false;
    	  		}
				
				
    		}
			
			
		//confirm paswword checking login	

		const confirm = document.getElementById("confirm");
			  confirm.addEventListener("keyup", (event) => {
							   let span_psw = document.getElementById("span-changePassword");
							  
							   const new_password = document.getElementById("new_password");
			    if(new_password.value===confirm.value) {
			     span_psw.innerHTML="Password is Matched";
			     span_psw.style.color="green";
			    }else{
			     span_psw.innerHTML="Password is not Matched";
			     span_psw.style.color="red";
			    }
			 });
			   
			   function checkpassword(){
			     var x = document.form.confirm.value;
			     var y = document.form.new_password.value;
			     console.log(x)
			     console.log(y)
			     
			     if(x === y){
			       return true
			     }else{

			       span_psw.innerHTML="Password not match";
			       return false;
			     }
			   }
			   
			   
	//Create drop down login in sidebar 		  
			   		   function toogleTeachers(){
						var teacher =  document.querySelector(".side-bar-teacher-details")
			   		   			 teacher.classList.toggle("indisplay")
			   		   	}

			   		   	function toogleStudent(){
							var student = document.querySelector(".side-bar-student-details")
			   		   			   student.classList.toggle("indisplay")
			   		   	}	
						
						
	