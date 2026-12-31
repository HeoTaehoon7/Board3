package com.green.board.rest.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

import com.green.board.users.dto.UserDto;
import com.green.board.users.mapper.UserMapper;

// @Controller
@RestController    // @Controller + @ResponseBody
public class BoardApiController {
    
	@Autowired
	private  UserMapper  userMapper;
	
	// /dupIdCheck/sky7
	@GetMapping("/dupIdCheck/{userid}")
	//@ResponseBody	
	public  String  dupIdCheck(
		@PathVariable  String	userid ) {
		
		UserDto  userDto = new UserDto();
		userDto.setUserid(userid);
		
		//  넘어온 userid 로 db 에서 조회한다
		UserDto  user = userMapper.getUser( userDto );
	
		String   result = ""; 
		if( user == null  )
			result = "<b class='green'>" + userid + "는 사용가능한 아이디입니다</b>";
		else
			result = "<b class='red'>"   + userid + "는 사용할 수 없는 아이디입니다</b>";
		return  result;
	}
	
	// /dupIdCheck2/sky7
	@GetMapping("/dupIdCheck2/{userid}")
	public  UserDto  dupIdCheck2(
			@PathVariable  String	userid ) {
		
		UserDto  userDto = new UserDto();
		userDto.setUserid(userid);
		
		//  넘어온 userid 로 db 에서 조회한다
		UserDto  user = userMapper.getUser( userDto );		
	
		return   user;
	}
}










