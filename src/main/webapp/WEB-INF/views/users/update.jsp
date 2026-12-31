<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<link rel="icon" type="image/ico"  href="/images/favicon.ico">
<link href="/css/common.css" rel="stylesheet" />

<style>
   td {
      text-align: center;      
   }
   td:nth-of-type(1) {  width:200px;  }
   
   input { width : 100%; }
   input[type=submit] { width : 100px; }
   

</style>

</head>
<body>
  <main>
    <h2>사용자 정보 수정</h2>
    <form  action="/Users/Update"    method="POST" >
      <table>
        <tr>
          <td>아이디</td>
          <td><input type="text"     name="userid"  value="${ user.userid }" readonly /></td>          
        </tr>
        <tr>
          <td>비밀번호</td>
          <td><input type="password" name="passwd"  value="${ user.passwd }" /></td>
        </tr>
        <tr>
          <td>이름</td>
          <td><input type="text"     value="${ user.username }" readonly /></td>
        </tr>
        <tr>
          <td>이메일</td>
          <td><input type="email"    name="email"  value="${ user.email }"/></td>
        </tr>
        <tr>
          <td>포인트</td>
          <td><input type="number"   name="upoint" value="${ user.upoint }"/></td>
        </tr>
        <tr>
          <td>가입일</td>
          <td><input type="text"   value="${ user.regdate }" readonly /></td>
        </tr>
        <tr>
          <td colspan="2">
             <input type="submit" value="수정" />
          </td>          
        </tr>
    
      </table>  
    </form>
  </main>
</body>
</html>







