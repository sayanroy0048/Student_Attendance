package in.Attendance.main.Service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;



public interface AttendanceService {

	public boolean attendance(String sid,String attendance);
	
    public List<Map<String,Object>> studentAttendanceDetails();

	public void delete(String sid, String date);
	
	public Long attendaceCount(String sid);
	
	public Long todaysAttendance();
}
