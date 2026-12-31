package com.green.board.board.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.green.board.board.dto.BoardDto;

@Mapper
public interface BoardMapper {

	List<BoardDto> getBoardList(String menu_id);

	void insertBoard(BoardDto boardDto);

	BoardDto getBoard(BoardDto boardDto);

	void deleteBoard(BoardDto boardDto);

}







