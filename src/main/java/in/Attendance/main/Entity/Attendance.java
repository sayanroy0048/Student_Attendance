package in.Attendance.main.Entity;

import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;

@Entity
public class Attendance {
	
	@EmbeddedId
	private AttendanceId key;
	private String time;
	private String status;
	private String attendance;
	
	public AttendanceId getKey() {
		return key;
	}
	public void setKey(AttendanceId key) {
		this.key = key;
	}
	public String getTime() {
		return time;
	}
	public void setTime(String time) {
		this.time = time;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getAttendance() {
		return attendance;
	}
	public void setAttendance(String attendance) {
		this.attendance = attendance;
	}
	
	
	
	
	

}
