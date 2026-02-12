package in.Attendance.main.Service;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import in.Attendance.main.Entity.Student;
import in.Attendance.main.Repository.StudentRepository;


@Service
public class StudentServiceImpl implements StudentService {
	
	@Autowired
	private StudentRepository StudentRepo;
	// fetching the name of the Directory from application.property where we will store our file .
	@Value("${upload.dir}")
 	private String uploadDir;

	@Override
	public boolean StudentAdd(String sid, MultipartFile image, 
			String FirstName,String LastName, String gender,
			String dob,String phone, String FatheName,
			int stdclass, String address, String email) throws IOException {
		
		Student student = new Student();
		
		String filename = image.getOriginalFilename();
		
		Path path = Paths.get(uploadDir + File.separator + filename);
		
		Files.write(path, image.getBytes());
		
		student.setSid(sid);
		student.setAddress(address);
		student.setDob(dob);
		student.setStdclass(stdclass);
		student.setEmail(email);
		student.setFirstName(FirstName);
		student.setLastName(LastName);
		student.setFatheName(FatheName);
		student.setImage(filename);
		student.setGender(gender);
		student.setPhone(phone);
		
		Student std = StudentRepo.save(student);
		
		if (null!=std)
			return true;
	
		return false;
	}

	
	public Student countOfStudent() {
		List<Student> student = StudentRepo.findAll();
		
		if(student.size()==0) return null;
		return student.get(student.size()-1);
	}
	
	
	@Override
	public String generateSid() {
		Student student = this.countOfStudent();
		int count=10000;
		String sid=null;
		
		//If Student table has no record.
		if(null==student) {
			sid="STD"+count;
			return sid;
		}
		
		//If Student table has At least one record.
		sid = student.getSid();
		
		//Sid in a form of STD10000 so removing digit part from the id then convert it in integer.
		int number = Integer.parseInt(sid.substring(3));
		number=number+1;
		sid="STD"+number;
			
		
		return sid;
		
	}


	@Override
	public List<List<Student>> getAllStudent() {
		
		List<List<Student>> allStudent = new ArrayList<>();
		
		List<Student> student = null;
		
		for(int i=1;i<=12;i++) {
			student = new ArrayList<>();
			student = StudentRepo.findAllByStdclass(i);
			allStudent.add(student);
		}
		  
		for(List<Student> students : allStudent) {
			
			for(Student std :students) {
				System.out.println("Student name :"+std.getFirstName());
			}
		}
		
		return allStudent;
	}


	@Override
	public Student getById(String id) {
		Optional<Student> student = StudentRepo.findById(id);
		if(!student.isPresent()) return null;
		Student std = student.get();
		return std;
	}


	@Override
	public List<Student> getByName(String Name) {
		
		List<Student> s = StudentRepo.findAllByFirstName(Name);
			
		return StudentRepo.findAllByFirstName(Name);
	}


	@Override
	public void deleteStudent(String sid) {
		StudentRepo.deleteById(sid);
		
	}


	@Override
	public boolean updateIFFileNameChange(String sid, MultipartFile image,
			String hidden_image,	String FirstName,String LastName,
			String gender, String dob, String phone, String FatheName,
			int stdclass, String address,
			String email) throws IOException {
		
		StudentRepo.deleteById(sid);
		
		String filename = image.getOriginalFilename();
		
		Path path = Paths.get(uploadDir + File.separator + hidden_image);
		
		Files.deleteIfExists(path);
		
		Path path1 = Paths.get(uploadDir + File.separator +filename);
		Files.write(path1, image.getBytes());
		
		Student student = new Student();
		
		student.setSid(sid);
		student.setAddress(address);
		student.setDob(dob);
		student.setStdclass(stdclass);
		student.setEmail(email);
		student.setFirstName(FirstName);
		student.setLastName(LastName);
		student.setFatheName(FatheName);
		student.setImage(filename);
		student.setGender(gender);
		student.setPhone(phone);
		
		Student std = StudentRepo.save(student);
		
		if (null!=std)
			return true;
	
		return false;

		
			
		
	}


	@Override
	public boolean updateIFFileNameNotChange(String sid,
			String hidden_image,	String FirstName,String LastName,
			String gender, String dob, String phone, String FatheName,
			int stdclass, String address,
			String email)
			throws IOException {
		
		//First delete the old value .
		
		StudentRepo.deleteById(sid);
		
		
		//then Save the new value in the database.
		Student student = new Student();
		
		student.setSid(sid);
		student.setAddress(address);
		student.setDob(dob);
		student.setStdclass(stdclass);
		student.setEmail(email);
		student.setFirstName(FirstName);
		student.setLastName(LastName);
		student.setFatheName(FatheName);
		student.setImage(hidden_image);
		student.setGender(gender);
		student.setPhone(phone);
		
		Student std = StudentRepo.save(student);
		
		if (null!=std)
			return true;
	
		return false;
	}


	@Override
	public Long totalStudent() {
		
		return StudentRepo.countTotalstd();
	}
	
	
	
	
	
	
	
	
	
	
	
	
	

}
