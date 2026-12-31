package com.green.board.users.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.users.dto.UserDto;
import com.green.board.users.mapper.UserMapper;

@Controller
@RequestMapping("/Users")
public class UserController {
	
	@Autowired
	private  UserMapper  userMapper;
	
	// /Users/WriteForm
	@RequestMapping("/WriteForm")
	public  ModelAndView  writeForm() {
		
		ModelAndView  mv  =  new ModelAndView();
		mv.setViewName("users/write");   // users/write.jsp
		return        mv;    
	}
	
	// /Users/Write
	@RequestMapping("/Write")
	public  ModelAndView  write( UserDto  userDto ) {
		// 넘어온 값 
		System.out.println("userDto:" + userDto );
		
		// db 에 저장 : insert
		userMapper.insertUser( userDto );
		
		// 조회페이지로 이동
		ModelAndView  mv  = new ModelAndView();
		mv.setViewName("redirect:/Users/List");		
		return        mv;
		
	}
	
	@RequestMapping("/List")
	public  ModelAndView   list() {
		
		// db 에서 조회
		List<UserDto> userList  =  userMapper.getUserList(); 
		System.out.println("userList:" + userList);
		
		ModelAndView  mv        =  new ModelAndView();
		mv.addObject("userList", userList );
		mv.setViewName("users/list");
		return        mv;
	}
	
	// /Users/Delete?userid=sky2
	@RequestMapping("/Delete")
	public   ModelAndView   delete( UserDto  userDto ) {
		
		// db 에서 넘어온 userid로 삭제
		userMapper.deleteUser( userDto );
		
		// 삭제후 목록 페이지로 이동
		ModelAndView  mv  = new ModelAndView();
		mv.setViewName("redirect:/Users/List");
		return        mv;
		
	}
	
	// /Users/UpdateForm?userid=sky
	@RequestMapping("/UpdateForm")
	public  ModelAndView   updateForm( UserDto  userDto  ) {
		//System.out.println( "userDto:" + userDto  );
		// UserDto [userid=sky, passwd=null, username=null, email=null, upoint=0, userlevel=null, regdate=null]
		// 넘어온 아이디로 수정할 자료를 검색(Oracle)
		UserDto  user  =  userMapper.getUser( userDto );
		System.out.println( "userDto:" + user  );
		
		// 검색한 자료를 model 에 담는다
		ModelAndView   mv  =  new ModelAndView();
		mv.addObject("user",  user );
		
		// 담은 data를 가지고 update.jsp 로 이동한다
		mv.setViewName("users/update");
		
		return        mv;
	}
	
	// http://localhost:8080/Users/Update
	@RequestMapping("/Update")
	public  ModelAndView   update( UserDto userDto ) {
		
		// 넘어온 정보로  db를 수정
		userMapper.updateUser( userDto );
		
		// 목록조회페이지로 이동
		ModelAndView  mv  = new ModelAndView();
		mv.setViewName("redirect:/Users/List");
		return        mv;
	}
	
}







