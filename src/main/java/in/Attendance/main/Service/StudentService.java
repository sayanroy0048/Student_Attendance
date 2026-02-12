package in.Attendance.main.Service;

import java.io.IOException;
import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import in.Attendance.main.Entity.Student;

public interface StudentService {
	
	public boolean StudentAdd(
	 String sid,
	 MultipartFile image,
	 String FirstName,
	 String LastName,
	 String gender,
	 String dob,
	 String phone,
	 String FatheName,
	 int stdclass,
	 String address,
	 String email) throws IOException;
	
	
	
	public String generateSid();
	
	public List<List<Student>> getAllStudent();
	
	public Student getById(String id);



	public List<Student> getByName(String Name);
	
	public void deleteStudent(String sid);
	
	public boolean updateIFFileNameChange(String sid,
	 MultipartFile image,
	 String hidden_image,
	 String FirstName,
	 String LastName,
	 String gender,
	 String dob,
	 String phone,
	 String FatheName,
	 int stdclass,
	 String address,
	 String email)throws IOException;



	public boolean updateIFFileNameNotChange(String trim,
			String hidden_image,
			String upperCase, String upperCase2,
			String upperCase3, String date, String phone,
			String upperCase4, int int1, String upperCase5,
			String email)throws IOException;


	public Long totalStudent();

	

}


