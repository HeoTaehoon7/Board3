package com.green.board.menus.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.menus.dto.MenuDto;
import com.green.board.menus.mapper.MenuMapper;

@Controller
public class MenuController {
	
	@Autowired
	private  MenuMapper  menuMapper;
	
	@RequestMapping("/Menus/List")
	public  String  list(  Model model ) {
		
		// 데이터 목록을 조회
		List<MenuDto> menuList = menuMapper.getMenuList();
		System.out.println( menuList );
		
		// JSP 파일에 담을 자료를 만들어야한다
		model.addAttribute("menuList", menuList);
		
		return  "menus/list";  // JSP를 호출
	}
	
	// http://localhost:8080/Menus/WriteForm
	@RequestMapping("/Menus/WriteForm")
	public  String  writeForm() {
		return   "menus/write";   // /WEB-INF/views/menus/write.jsp
	}
	
	///Menus/Write?menu_id=MENU04&menu_name=JAVA&menu_seq=4
	@RequestMapping("/Menus/Write")
	public  String  write(MenuDto  menuDto, Model model ) {
		// 넘어온 값
		System.out.println( menuDto );
		
		// db 에 저장
		menuMapper.insertMenu( menuDto );
			
		return  "redirect:/Menus/List";
		/*
		List<MenuDto>  menuList = menuMapper.getMenuList();
		model.addAttribute("menuList", menuList );		
		return "menus/list"; // 목록보기
		*/
	}
	
//	public  String  write(String menu_id, String menu_name, int menu_seq) {
//		System.out.println( menu_id  );
//		System.out.println( menu_name );
//		System.out.println( menu_seq  );
//		return "menus/list";
//	}
	
	// /Menus/Delete?menu_id=MENU09
	@RequestMapping("/Menus/Delete")
	public  String   delete( String  menu_id ) {
		
		MenuDto menuDto = new MenuDto(menu_id, null, 0);
		
		// menu_id 데이터를 삭제
		menuMapper.deleteMenu( menuDto );
		
		
		return  "redirect:/Menus/List";
	}
	
	// /Menus/UpdateForm?menu_id=MENU03
	@RequestMapping("/Menus/UpdateForm")
	public  ModelAndView   updateForm( String  menu_id ) {
		
		// 넘어온 menu_id 로 수정할 데이터를 조회한다
		MenuDto   menuDto  =  new MenuDto( menu_id, null, 0  ); // 넘겨줄 값
		MenuDto   menu     =  menuMapper.getMenu( menuDto  );  // menu : 조회된 메누
		System.out.println( menu );  // 조회된 결과
		
	    ModelAndView   mv  =  new ModelAndView();
	    mv.addObject("menu",   menu );
	    mv.setViewName("menus/update");	// menus/update.jsp -> 수정항목입력할  	
		
		return  mv;  
	}  
	
	// /Menus/Update?menu_id=MENU04&menu_name=%EC%9E%90%EB%B0%94&menu_seq=1
	@RequestMapping("/Menus/Update")
	public  ModelAndView   update( MenuDto menuDto ) {
		System.out.println( menuDto );
		// 넘어온 정보로 db 를 수정
		menuMapper.updateMenu( menuDto );		
		
		// 수정후 목록으로 이동
		ModelAndView  mv  = new ModelAndView();
		mv.setViewName("redirect:/Menus/List");
		return        mv;
	}
	
	// /Menus/WriteForm2
	@RequestMapping("/Menus/WriteForm2")
	public   ModelAndView   writeForm2() {
		ModelAndView  mv = new ModelAndView();
		mv.setViewName("menus/write2");  // menus/write2.jsp
		return        mv;
	}
	
	// /Menus/Write2?menu_name=docker
	@RequestMapping("/Menus/Write2")
	public  ModelAndView  write2( String  menu_name  ) {
		
		// 넘어온 menu_name 으로 새로운 메뉴를 oracle 에 추가한다
		MenuDto  menuDto  =  new MenuDto(null, menu_name, 0);
		menuMapper.insertMenu2( menuDto );
		
		// 목로보기롤 돌아간다
		ModelAndView  mv  =  new ModelAndView();
		mv.setViewName("redirect:/Menus/List");		
		return        mv;
	}   
	
	
}








