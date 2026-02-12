package in.Attendance.main.Repository;

import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import in.Attendance.main.Entity.Attendance;
import in.Attendance.main.Entity.AttendanceId;

public interface AttendanceRepository extends JpaRepository<Attendance, AttendanceId>{

	@Query(value="select s.image, s.sid,s.first_name,s.stdclass,a.date,a.time,"
			+ "a.attendance,a.status,a.time from student s , attendance a"
			+ " where a.sid=s.sid ;",nativeQuery=true)
	public List<Map<String,Object>> getStudentAttendanceDetails();
	
	
	@Query(value="SELECT * FROM attendance a where a.sid=:SID and a.date=:DATE",nativeQuery=true)
	public Optional<Attendance> checkDuplicate(@Param("SID") String sid,@Param("DATE") String date);
	
	
	public void deleteById(AttendanceId key);
	
	
	@Query(value="SELECT COUNT(sid) as 'count' from attendance a where a.sid=:SID",nativeQuery=true)
	public Long attCount(@Param("SID") String sid);
	
	
	@Query(value="SELECT COUNT(*) as 'count' from attendance a"
			+ " where a.date=:DATE and a.attendance=:ATTENDANCE",nativeQuery=true)
	public Long todayAttendance(@Param("DATE") String date,@Param("ATTENDANCE") String atttendance);
	
	
	
	
	
	
	
	
	
	

}
