package in.Attendance.main.Repository;



import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import in.Attendance.main.Entity.Login;

@Repository
public interface LoginRepository extends JpaRepository<Login, String> {

	 Optional<Login> findByusername(String username);
}
