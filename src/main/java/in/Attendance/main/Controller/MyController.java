package in.Attendance.main.Controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ClassPathResource;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import in.Attendance.main.Entity.Login;
import in.Attendance.main.Entity.Student;
import in.Attendance.main.Repository.LoginRepository;
import in.Attendance.main.Service.AttendanceService;
import in.Attendance.main.Service.LoginService;
import in.Attendance.main.Service.MailService;
import in.Attendance.main.Service.StudentService;
import jakarta.servlet.http.HttpSession;


@Controller
public class MyController {

	@Autowired
	private LoginRepository repo; 
	
	
	@Autowired
	private LoginService loginService;
	
	@Autowired
	private MailService mailService;
	
	@Autowired
	private StudentService studentService;
	
	@Autowired
	private AttendanceService attendanceService;
	
	
	
	@GetMapping("/home")
	public String Home() {
		return "home";
	}
	
	@GetMapping("/login_p")
	public String Login() {
		return "login_page";
	}
	
	@GetMapping("/admin/dashboard")
	public String admin_dashboard(Model model) {
		long count=studentService.totalStudent();
		
		long countToday=attendanceService.todaysAttendance();
		
		model.addAttribute("count",count);
		model.addAttribute("countToday",countToday);
		return "dashboard";
	}
	
	@GetMapping("/user/dashboard")
	public String user_dashboard() {
		return "user_dahsboard";
	}
	
	@PostMapping("/save")
	public String SaveUser(@RequestParam("username") String username,
						   @RequestParam("password") String password,Model model) {
		
		
		if(!username.equals("") && !password.equals("")) {
			System.out.println("Username:"+username);
			System.out.println("Password:"+password);
			
			
			Login login = loginService.save(username, password);
			
			model.addAttribute("msg","No register");
			if(null!=login) {
				model.addAttribute("msg","Successfuly registered.");
			}
			
		}
		
		
		return "SignUp";
	}
	
	@GetMapping("/sign_up")
	public String SignUpPage() {
		return "SignUp";
	}
	
	@PostMapping("/forgot_password")
	public String verify_mail(@RequestParam("email") String emailId,HttpSession session,Model model) throws Exception {
		
		boolean isTrue = mailService.Verify(emailId,session);
		
		if(isTrue) {
			return "Otp_page";
		}else {
			model.addAttribute("Wrong_Email", "Wrong Email ID .");
			return "fotgot_password" ;
		}
		
		
	}
	
	@PostMapping("/otp")
	public String opt_verification(@RequestParam("otp") String userOtp,
			HttpSession session,Model model) {
		
		System.out.println("my otp is :"+userOtp);
		
		LocalTime time = LocalTime.now();
		int current_time = time.getHour()*60*60 + time.getMinute()*60 + time.getSecond();
		
		String Correct_otp =(String) session.getAttribute("OTP");
		int Correct_time = (int)(session.getAttribute("time"));
		
		System.out.println("Correct otp is :"+Correct_otp);
		System.out.println("time difference is :"+(current_time - Correct_time));
		
		if((current_time - Correct_time) > 180) {
			System.out.println("OTP is expired");
			model.addAttribute("OTP_msg","OTP expired");
			return "Otp_page";
		}else {
			if( !userOtp.equals(Correct_otp) ) {
				System.out.print("wrong otp");
				model.addAttribute("OTP_msg","You are Entered Wrong OTP.");
				return "Otp_page";
			}
		}
		
		
		return "changePassword";
	}
	
	@PostMapping("/change_password")
	public String change_Password(@RequestParam("new_password") String password,
			HttpSession session,Model model) {
		
		boolean isTrue =loginService.changePassword(password, session);
		
		
		model.addAttribute("Password_msg","Due to Some Error Password not changed.");
		
		if(isTrue) {
			model.addAttribute("Password_msg", "Password have been successfuly changed.");
		}
		
		return "changePassword";
	}
	
	
	
	@GetMapping("/forgot_password")
	public String forGotPassword() {
		
		return "fotgot_password";
	}
	
	
	@GetMapping("/admin/AddStudent")
	public String addStudentForm(Model model) {
		String StudentId = studentService.generateSid();
		model.addAttribute("StudentId",StudentId);
		return "AddStudent";
	}
	
	@PostMapping("/admin/Add_Student")
	public String AddStudent(@RequestParam("image") MultipartFile image,
						@RequestParam("sid") String sid,
						@RequestParam("FirstName")String firstname,
						@RequestParam("LastName") String lastname,
						@RequestParam("gender") String gender,
						@RequestParam("dob") String date,
						@RequestParam("phone") String phone,
						@RequestParam("FatheName") String fathername,
						@RequestParam("class") String Class,
						@RequestParam("address") String address,
						@RequestParam("email") String email,Model model) {
		
		System.out.println("image name "+image);
		System.out.println("first name : "+firstname);
		System.out.println("last name : "+lastname);
		System.out.println("Student id : "+sid);
		System.out.println("Gender : "+gender);
		System.out.println("date : "+date);
		System.out.println("phone : "+phone);
		System.out.println("Class : "+Class);
		System.out.println("Address : "+address);
		
		boolean x = false;
		 try {
			x = studentService.StudentAdd(sid,  image, 
					 firstname.toUpperCase(), lastname.toUpperCase(),  gender.toUpperCase(),
					 date, phone,  fathername.toUpperCase(),
					 Integer.parseInt(Class),  address.toUpperCase(),  email);
		} catch (IOException e) {
			e.printStackTrace();
		}
		 
		 if(x) {
			 model.addAttribute("student_msg", " **Student details have been Successfuly saved**");
		 }else {
			 model.addAttribute("student_msg","**Error has been occured**");
		 }
		
		return "redirect:/admin/AddStudent";
//		 return "redirect:/admin/StudentDetails";
	}
	
	@PostMapping("/admin/update")
	public String update(@RequestParam("image") MultipartFile image,
			@RequestParam("hidden-file-name") String hidden_image,
			@RequestParam("sid") String sid,
			@RequestParam("FirstName")String firstname,
			@RequestParam("LastName") String lastname,
			@RequestParam("gender") String gender,
			@RequestParam("dob") String date,
			@RequestParam("phone") String phone,
			@RequestParam("FatheName") String fathername,
			@RequestParam("class") String Class,
			@RequestParam("address") String address,
			@RequestParam("email") String email,Model model) {
		
		
//		studentService.deleteStudent(sid);
		try {
			
			if(image.isEmpty()) {
				
				boolean x = false;
				try {
					x= studentService.updateIFFileNameNotChange(sid.trim(),hidden_image, 
								 firstname.toUpperCase(), lastname.toUpperCase(),  gender.toUpperCase(),
								 date, phone,  fathername.toUpperCase(),
								 Integer.parseInt(Class),  address.toUpperCase(),  email);
				}catch(Exception e) {
					e.printStackTrace();
				}
				
				if(x) {
					
				}else {
					
				}
				
			}else {
					
					boolean x = false;
					 try {
						x = studentService.updateIFFileNameChange(sid.trim(),  image,hidden_image, 
								 firstname.toUpperCase(), lastname.toUpperCase(),  gender.toUpperCase(),
								 date, phone,  fathername.toUpperCase(),
								 Integer.parseInt(Class),  address.toUpperCase(),  email);
					} catch (IOException e) {
						e.printStackTrace();
					}
					 
					 if(x) {
						 System.out.println("update");
						 model.addAttribute("student_msg", " **Student details have been Successfuly saved**");
					 }else {
						 model.addAttribute("student_msg","**Error has been occured**");
					 }
				
					
				
				
			}
		
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return "redirect:/admin/StudentDetails";
		
		
	}
	
	@GetMapping("/admin/StudentDetails")
	public String StudentDetails(Model model) {
		List<List<Student>> students = studentService.getAllStudent();
		model.addAttribute("allStudents",students);
		return "StudentDetails";
		
	}
	
	
	@PostMapping("/admin/studentDetailsById")
	public String searchBy(@RequestParam("search-input-box") String value,
			@RequestParam("search-btn") String btn,Model model) {
		
		System.out.println("Value is :"+value);
		System.out.println("Button Name is :"+btn);
		
		if(btn.equals("search-by-sid")) {
			Student Student =studentService.getById(value);
			if(null!=Student) {
				model.addAttribute("StudentDetailsById", Student);
			}else {
				model.addAttribute("StudentDetailsById", null);
			}
		}else if(btn.equals("search-by-name")) {
			
			List<Student> allStudentByName=studentService.getByName(value.toLowerCase());
			if(!allStudentByName.isEmpty()) {
				
				model.addAttribute("allStudentByName",allStudentByName);
			}else {
				System.out.println("VALUE IS NULL....");
				model.addAttribute("allStudentByName",allStudentByName);
			}
			
			
		}
		return "StudentDetails";
		
	}
	
	
	@PostMapping("/admin/detele-update")
	public String DeleteUpdate(@RequestParam("hidden-sid") String sid ,
			@RequestParam("action") String btn,Model model ) {
		
		if(btn.equals("delete")) {
			studentService.deleteStudent(sid);
//			return "StudentDetails";
		}else if(btn.equals("update")) {
			Student student = studentService.getById(sid);
			model.addAttribute("student",student);
			return "update";
		}
		return "redirect:/admin/StudentDetails";
	}
	
	
	@PostMapping("/admin/studentProfile")
	public String profile(@RequestParam("sid") String sid,Model model) {
		 Student std = studentService.getById(sid);
		 String count = attendanceService.attendaceCount(sid).toString();
		 
		 model.addAttribute("count",count);
		 model.addAttribute("std",std);
		return "profile";
		
		
	}
	
	
	
	
	
	
	
	// Student attendance..
	
	@PostMapping("/admin/attendance")
	public String getsid(@RequestParam("sid") String sid,
			@RequestParam("attendance") String attendance,Model model)
	{
		System.out.println("sid is :"+sid);
		boolean x=attendanceService.attendance(sid,attendance);
		
		if(x) {
			
			model.addAttribute("msg","Attendance of the Student has been Done successfully");	
			
		}else {
			model.addAttribute("msg","Already Attendance has been Done");
			
		}
		return "AttendanceMsg";
		
	}
	
	
	@PostMapping("/admin/studentAttendanceDetails")
	public String getAttendanceDetails(@RequestParam("attendance_check") String btn,Model model) {
		
		
		if(btn.equals("studentAttendance"))
		{
			List<Map<String,Object>> list=attendanceService.studentAttendanceDetails();
			
			
			
			for(Map<String,Object> row :list) {
				System.out.println("Sid is :"+row.get("sid"));
				System.out.println("Sid is :"+row.get("first_name"));
				System.out.println("Sid is :"+row.get("stdclass"));
				System.out.println("Sid is :"+row.get("attendance"));


				
			}
			model.addAttribute("list",list);
			return "StudentAttendance" ;
		}
		return null;
		
	}
	
	@GetMapping("/admin/attendacePage")
	public String AttendanceEntryPoint() {
		
		return "AttendancePage";
	}
	
	
	
	@PostMapping("/admin/studentattdelete")
	public String deleteStdAttendance(@RequestParam("hidden-sid") String sid,
			@RequestParam("hidden-date") String date) {
		
		attendanceService.delete(sid,date);
		
		return "redirect:/admin/StudentDetails";
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}

