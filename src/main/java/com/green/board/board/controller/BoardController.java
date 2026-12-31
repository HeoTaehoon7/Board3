package com.green.board.board.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.board.dto.BoardDto;
import com.green.board.board.mapper.BoardMapper;
import com.green.board.menus.dto.MenuDto;
import com.green.board.menus.mapper.MenuMapper;

@Controller
@RequestMapping("/Board")
public class BoardController {

	@Autowired
	private  MenuMapper   menuMapper;
	
	@Autowired
	private  BoardMapper  boardMapper;
	
	// /Board/List?menu_id=MENU07
	@GetMapping("/List")
	public  ModelAndView  list(String menu_id) {
		
		// 메뉴목록 조회
		List<MenuDto>  menuList  = menuMapper.getMenuList();
		
		// 게시물목록 조회
		List<BoardDto> boardList = boardMapper.getBoardList(menu_id);
		System.out.println("boardList:" + boardList);
		
		
		ModelAndView  mv  =  new ModelAndView();
		mv.addObject("menuList",  menuList );
		mv.addObject("boardList", boardList );
		mv.addObject("menu_id",  menu_id);
		mv.setViewName("board/list");
		return        mv;
		
	}
	
	// /Board/WriteForm?menu_id=MENU01
	@GetMapping("/WriteForm")
	public  ModelAndView  writeForm(String menu_id) {
		List<MenuDto>  menuList = menuMapper.getMenuList();
		
		ModelAndView  mv  =  new ModelAndView();
		mv.addObject("menuList", menuList );
		mv.addObject("menu_id",  menu_id  );
		mv.setViewName("board/write");
		return        mv;
	}
	
	// /Board/Write
	@PostMapping("/Write")
	public  ModelAndView  write( BoardDto boardDto  ) {
		// 넘어온 값(boardDto)으로 게시글 저장 
		System.out.println("boardDto:" + boardDto);
		
		boardMapper.insertBoard( boardDto );
		
		String        menu_id  = boardDto.getMenu_id();
		ModelAndView  mv       = new ModelAndView();
		mv.setViewName("redirect:/Board/List?menu_id=" + menu_id);
		return        mv;
	}
	
	// /Board/View?menu_id=MENU01&idx=1
	@GetMapping("/View")	
	public  ModelAndView  view(BoardDto boardDto) {
		
		// 메뉴 목록 조회
		List<MenuDto>  menuList  =  menuMapper.getMenuList();
		
		// idx 로 View 에 보여줄 게시글 조회
		BoardDto       board     =  boardMapper.getBoard( boardDto  );
		if(board.getContent() != null) {
			String         content   =  board.getContent().replace("\n", "<br>" );
			board.setContent(content);
		}
		
		String         menu_id   =  boardDto.getMenu_id();
		
		ModelAndView  mv = new ModelAndView();
		mv.addObject("menuList", menuList);
		mv.addObject("menu_id",  menu_id);
		mv.addObject("board",    board);
		mv.setViewName("board/view");
		return        mv;
		
	}
	
	// /Board/Delete/MENU04/3
	@GetMapping("/Delete/{menu_id}/{idx}")
	public  ModelAndView   delete( BoardDto boardDto ) {
		// idx 롤 삭제
		boardMapper.deleteBoard( boardDto  );		
		
		String  menu_id  =   boardDto.getMenu_id();
		
		// 목록 페이지로 돌아간다
		ModelAndView  mv  = new ModelAndView();
		mv.setViewName("redirect:/Board/List?menu_id=" + menu_id );
		return        mv;
	}
}




















