package in.Attendance.main.Service;

import in.Attendance.main.Entity.Login;
import jakarta.servlet.http.HttpSession;

public interface LoginService {
	public Login save(String username,String password);

	public boolean changePassword(String password, HttpSession session);

//	public Login changePassword(String password, HttpSession session);
}
