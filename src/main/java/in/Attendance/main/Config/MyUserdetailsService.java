package in.Attendance.main.Config;



import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import in.Attendance.main.Entity.Login;
import in.Attendance.main.Repository.LoginRepository;


@Service
public class MyUserdetailsService implements UserDetailsService {

	@Autowired
	private LoginRepository loginrepo;

	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		
		   Optional<Login> login =  loginrepo.findByusername(username);
		   
		   if(login.isPresent()) {
			   var loginObj = login.get();
			   
			   return User.builder().username(loginObj.getUsername())
					                .password(loginObj.getPassword())
					                .roles(loginObj.getRole())
					                .build();
		   }else {
			   
			   throw new UsernameNotFoundException(username);
		   }
		
		
	}
}
