<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
  <%@taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core"  %> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>메뉴 목록</title>

<link rel="icon" type="image/ico"  href="/images/favicon.ico">
<link href="/css/common.css" rel="stylesheet" />

<style>
   td { text-align: center; }
     
   td[colspan="5"] {
      text-align: right;      
   } 
   
   #table tr:first-child {
      background-color: #888;
      font-weight: bold;      
      th, td {
         border-color:white;
         color : white;
      }
   }
   
   #menu a { color:white; }

</style>

</head>
<body>
  <main>
    <!-- 메뉴 리스트 -->
    <%@include file="/WEB-INF/include/menus.jsp" %> 
    
    <!-- 게시물 목록 -->
    <h2>${ menu_id } 게시판</h2>
    
    <table  id="table">
      <tr>
        <th>번호</th>
        <th>제목</th>
        <th>작성자</th>
        <th>날짜</th>
        <th>조회수</th>
      </tr>
      <tr>
        <td colspan="5">
          <a href="/Board/WriteForm?menu_id=${menu_id}">새 게시물 추가</a>
          &nbsp;&nbsp;&nbsp;
          <a href="/">Home</a>
        </td>  
      </tr>
      
      <c:forEach  var="board"  items="${ boardList }">
      <tr>
        <td>${ board.idx      }</td>
        <td>
          <a href="/Board/View?menu_id=${menu_id}&idx=${board.idx}" >
        	${ board.title    }
          <a/>
        </td>
        <td>${ board.writer   }</td>
        <td>${ board.regdate  }</td>
        <td>${ board.hit      }</td>
      </tr>
      </c:forEach>
      
          
    </table>
    
  </main>
</body>
</html>








