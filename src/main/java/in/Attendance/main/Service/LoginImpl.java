package in.Attendance.main.Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import in.Attendance.main.Entity.Login;
import in.Attendance.main.Repository.LoginRepository;
import jakarta.servlet.http.HttpSession;

@Service
public class LoginImpl implements LoginService {
	
	
	@Autowired
	private LoginRepository Loginrepo;
	
	@Autowired
	private PasswordEncoder encoder;

	@Override
	public Login save(String username,String password) {
		
		Login log = new Login();
		
		
		log.setUsername(username);
		log.setPassword(encoder.encode(password));
		log.setRole("USER");
		
		return Loginrepo.save(log);
		
		// TODO Auto-generated method stub
		
	}

	

	@Override
	public boolean changePassword(String password,HttpSession session) {
		String email = (String) session.getAttribute("email");
		Login login=null;
		if(null!=email) {
			
			this.save(email,password);
			return true;
			
		}
		return false;
		
		
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

}
