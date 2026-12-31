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
   
   tr:first-child {
      background-color: #888;
      font-weight: bold;      
      td {
         border-color:white;
         color : white; 
      }
   }
   
   td[colspan="5"] {
      text-align: right;      
   } 

</style>

</head>
<body>
  <main>
    <h2>사용자 목록</h2>
    <table>
      <tr>
       <td>아이디</td>
       <td>이름</td>
       <td>이메일</td>
       <td>등급</td>
       <td>가입일</td>
       <td>삭제</td>
       <td>수정</td>
      </tr>
      
      <tr>
       <td colspan="7">
         <a href="/Users/WriteForm">사용자 추가</a>          
       </td> 
      </tr>
      
      <c:forEach var="user" items="${ userList }"  >
      <tr>
       <td>${ user.userid     }</td>
       <td>${ user.username   }</td>
       <td>${ user.email      }</td>
       <td>${ user.userlevel  }</td>
       <td>${ user.regdate    }</td>
       <td><a href="/Users/Delete?userid=${user.userid}">삭제</a></td>
       <td><a href="/Users/UpdateForm?userid=${user.userid}">수정</a></td>
      </tr>
      </c:forEach>
    
    </table>
  </main>
</body>
</html>








