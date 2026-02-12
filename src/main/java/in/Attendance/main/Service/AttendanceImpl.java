package in.Attendance.main.Service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import in.Attendance.main.Entity.Attendance;
import in.Attendance.main.Entity.AttendanceId;
import in.Attendance.main.Repository.AttendanceRepository;

@Service
public class AttendanceImpl implements AttendanceService {
	
	@Autowired
	private AttendanceRepository attendanceRepo;

	@Override
	public boolean attendance(String sid,String attendance) {
	
		LocalDate localdate = LocalDate.now();
		LocalTime localtime = LocalTime.now();
		
		//before the time in a form of 12:12:3014561521  and now  12:13(HH:mm)  HH-> 24-hour clock(00 to 23) 
		//hh->12-hour clock format (01 to 12) and mm ->minutes and MM-> Months 
		DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
		String formattedTime = localtime.format(timeFormatter);
		
		//convert date and time in String format 
		String date = localdate.toString();
		String time = localtime.toString();
		
		//Extract the hours from the time to check the status like on-time or late or Early .
		int hour = localtime.getHour();
		String status;
		if(hour>=10 && hour<=11) {
			status = "ON-TIME";
		}else if(hour < 10) {
			status = "EARLY";
		}else {
			status = "LATE";
		}
		
		AttendanceId key = new AttendanceId();
		
		key.setDate(date);
		key.setSid(sid);
		
		Attendance att = new Attendance();
		
		att.setKey(key);
		att.setTime(formattedTime);
		att.setStatus(status);
		att.setAttendance(attendance);
		
		Optional<Attendance> record =attendanceRepo.checkDuplicate(sid,date);
		
		if(record.isPresent()) {
			return false;
		}else {
			Attendance a =  attendanceRepo.save(att);
			return true;
		}
		
		

	
		
		
		
		
	}

	@Override
	public List<Map<String, Object>> studentAttendanceDetails() {
		List<Map<String,Object>> list = attendanceRepo.getStudentAttendanceDetails();
		return list;
	}

	@Override
	public void delete(String sid, String date) {
		
		AttendanceId key = new AttendanceId();
		key.setDate(date);
		key.setSid(sid);
		
		
		attendanceRepo.deleteById(key);
		
	}

	@Override
	public Long attendaceCount(String sid) {
		Long count = attendanceRepo.attCount(sid);
		return count;
	}

	@Override
	public Long todaysAttendance() {
		String date = LocalDate.now().toString();
		String attendance ="present";
		
		
		return attendanceRepo.todayAttendance(date,attendance);
	}
	
	
	
	
	
	
	
	
	
	
	
	

}
