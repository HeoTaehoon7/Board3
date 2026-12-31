package com.green.board.users.dto;

public class UserDto {
	// fields
	private  String  userid;
	private  String  passwd;
	private  String  username;
	private  String  email;
	private  int     upoint;
	private  String  userlevel; // 새싹회원, 나무회원, ...
	private  String	 regdate;
	
	// Constructor
	public UserDto() {}
	public UserDto(String userid, String passwd, String username, 
			String email, int upoint, String userlevel,
			String regdate) {
		this.userid = userid;
		this.passwd = passwd;
		this.username = username;
		this.email = email;
		this.upoint = upoint;
		this.userlevel = userlevel;
		this.regdate = regdate;
	}
	
	// Getter / Setter
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getPasswd() {
		return passwd;
	}
	public void setPasswd(String passwd) {
		this.passwd = passwd;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public int getUpoint() {
		return upoint;
	}
	public void setUpoint(int upoint) {
		this.upoint = upoint;
	}
	public String getUserlevel() {
		return userlevel;
	}
	public void setUserlevel(String userlevel) {
		this.userlevel = userlevel;
	}
	public String getRegdate() {
		return regdate;
	}
	public void setRegdate(String regdate) {
		this.regdate = regdate;
	}
	
	// toString()
	@Override
	public String toString() {
		return "UserDto [userid=" + userid + ", passwd=" + passwd + ", username=" + username + ", email=" + email
				+ ", upoint=" + upoint + ", userlevel=" + userlevel + ", regdate=" + regdate + "]";
	}
			
}









