package in.Attendance.main.Entity;


import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table
public class Student {
		
	@Id
	private String sid;
	private String image;
	@Column(name="firstName")
	private String firstName;
	private String lastName;
	private String gender;
	private String dob;
	private String phone;
	private String fatheName;
	private int stdclass;
	private String address;
	private String email;
	
	 
	public String getSid() {
		return sid;
	}
	public void setSid(String sid) {
		this.sid = sid;
	}
	public String getImage() {
		return image;
	}
	public void setImage(String image) {
		this.image = image;
	}
	public String getFirstName() {
		return firstName;
	}
	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}
	public String getLastName() {
		return lastName;
	}
	public void setLastName(String lastName) {
		this.lastName = lastName;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getDob() {
		return dob;
	}
	public void setDob(String dob) {
		this.dob = dob;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getFatheName() {
		return fatheName;
	}
	public void setFatheName(String fatheName) {
		this.fatheName = fatheName;
	}
	public int getStdclass() {
		return stdclass;
	}
	public void setStdclass(int stdclass) {
		this.stdclass = stdclass;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	
	
	
	
	
		
		
}
