package in.Attendance.main.Entity;

import java.io.Serializable;
import java.util.Objects;

import jakarta.persistence.Embeddable;

@Embeddable
public class AttendanceId implements Serializable{
	
	private String sid;
	private String date ;
	
	
	public String getSid() {
		return sid;
	}
	public void setSid(String sid) {
		this.sid = sid;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	
	
	
	//to search weather this key is already present in the bucket (First Level Cache) or not.
	@Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        AttendanceId that = (AttendanceId) o;
        // Objects.equals handles Strings perfectly
        return Objects.equals(sid, that.sid) && Objects.equals(date, that.date);
    }

	
	//It takes sid and date and generate a Unique hashcode which help to identify each object in the hash(bucket) Uniquely 
	//java internally converts all the primary into a hash code but here we want to create a composite key 
	//so we have to define which attributes are the part of the composite key .
	//
    @Override
    public int hashCode() {
        // Objects.hash handles Strings perfectly
        return Objects.hash(sid, date);
    }
	
	

}
