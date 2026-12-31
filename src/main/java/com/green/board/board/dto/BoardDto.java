package com.green.board.board.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor; 

// Lombok Annotation
@Data  // @Getter + @Setter
       // + @ToString + HashCode + equals
@NoArgsConstructor  // 기본생성자
@AllArgsConstructor // 모든인자 생성자 
/*
@Getter             // Getter
@Setter             // Setter 
@ToString           // toString
*/
public class BoardDto {
	// Fields
	private int     idx;
	private String  menu_id;
	private String  title;
	private String  content;
	private String  writer;
	private String  regdate;
	private int     hit;
	
}







