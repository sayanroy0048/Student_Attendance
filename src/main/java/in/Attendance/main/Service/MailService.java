package in.Attendance.main.Service;

import java.time.LocalTime;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import in.Attendance.main.Entity.Login;
import in.Attendance.main.Repository.LoginRepository;
import jakarta.servlet.http.HttpSession;

@Service
public class MailService {
	
	@Autowired
	private LoginRepository loginrepo;
	
	@Autowired
	private JavaMailSender mailSender;
	
	@Value("${spring.mail.username}")
	private String SourceMailId;
	
	
	int lowerbound =1000;
	int upperbound=9999;
	
	int range = upperbound-lowerbound+1;

	public boolean Verify(String DestinationemailId,HttpSession session) throws Exception {
		
		Optional<Login> loginobj = loginrepo.findById(DestinationemailId);
		
		if(!loginobj.isPresent())
			return false;
		
		
		
		SimpleMailMessage mailMessage = new SimpleMailMessage();
		mailMessage.setFrom(SourceMailId);
		mailMessage.setTo(DestinationemailId);
		mailMessage.setSubject("<h4>Please Verify your Email.</h4>");
		
		int random = (int)((Math.random()*range)+lowerbound);
		
		String otp = random+"";
		
		String text  = "<div style ='border:1px solid black;'>"
						+"<h4 style='color:red;'>"
						+ "OTP is : "+otp
						+"</h4>"
						+"</div>";
		mailMessage.setText(text);
		
		// to get the current time in Minute.
		
		LocalTime time = LocalTime.now();
		
		// convert total time into second.
		int current_time = time.getHour()*60*60 +time.getMinute()*60 + time.getSecond();
		
		// Set Email,OTP and Time into session.
		session.setAttribute("email", DestinationemailId);
		session.setAttribute("OTP",otp);
		session.setAttribute("time", current_time);
		
		
		mailSender.send(mailMessage);
		
		
		
		
		return true ;
	}
}
