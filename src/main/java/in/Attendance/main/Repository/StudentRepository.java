package in.Attendance.main.Repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import in.Attendance.main.Entity.Student;

@Repository
public interface StudentRepository extends JpaRepository<Student, String>{
	 List<Student> findAllByOrderByStdclassAsc();
	 List<Student> findAllByStdclass(int stdClass);
	 List<Student> findAllByFirstName(String Name);
	 
	 @Query(value="SELECT COUNT(*) AS 'count' from student",nativeQuery=true)
	 public Long countTotalstd();
}
