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
   td:nth-of-type(1) {  
      width:200px;  
      background-color: #888;
      color: white;
   }
   tr:last-of-type > td { background-color: #fff;  }
   
   input { width : 100%; }
   input[type=submit] { width : 100px; }
   
   .tduserid {
      text-align : left;
      input[type="text"] {
         width :  300px;
      }
      input[type="button"] {
         width :  100px;
      }
   } 
   
   .red   {  color: red; font-weight: bold; }
   .green {  color: green; font-weight: bold; }
   

</style>

</head>
<body>
  <main>
    <h2>사용자 추가</h2>
    <form  action="/Users/Write" method="POST" >
      <table>
        <tr>
          <td><span class="red">*</span> 사용자 아이디</td>
          <td class="tduserid">
            <input type="text" name="userid" placeholder="아이디" />
            <input type="button" value="중복확인"  id="dupIdCheck" />
            <input type="button" value="중복확인2" id="dupIdCheck2" />
            <span id="msg"></span>
          </td>
        </tr>
        <tr>
          <td><span class="red">*</span> 비밀번호</td>
          <td><input type="password" name="passwd" id="pwd1" /></td>
        </tr>
        <tr>
          <td><span class="red">*</span> 비밀번호 확인</td>
          <td><input type="password"  id="pwd2"  /></td>
        </tr>
        <tr>
          <td><span class="red">*</span> 이름</td>
          <td><input type="text" name="username" /></td>
        </tr>
        <tr>
          <td>이메일</td>
          <td><input type="email" name="email" /></td>
        </tr>
        <tr>
          <td>포인트</td>
          <td>1000</td>
        </tr>
        <tr>
          <td>가입일</td>
          <td><span id="regdate"></span></td>
        </tr>
        <tr>
          <td colspan="2">
             <input type="submit" value="등록" />
          </td>          
        </tr>
    
      </table>  
    </form>
  </main>
  
  <script>
    // 날짜롤 조회 출력 - 페이지가 시작될때
    const  regdateEl    =  document.querySelector('#regdate')
    regdateEl.innerHTML =  (new Date()).toLocaleString(); 
    
    // client validation
    // - form action 이 발생할때( submit 이벤트가 발생될때) 
    const   formEl        =  document.querySelector('form')
    const   useridEl       =  document.querySelector('[name="userid"]')
    const   pwd1El         =  document.querySelector('#pwd1')
    const   pwd2El         =  document.querySelector('#pwd2')
    const   usernameEl     =  document.querySelector('[name="username"]')
    const   dupIdCheckEl   =  document.querySelector('#dupIdCheck')
    const   dupIdCheck2El  =  document.querySelector('#dupIdCheck2')
    const   msgEl          =  document.querySelector('#msg')
    
    let     chkOk          =  true;
    let     clickDup       =  false;
    let     dupOk          =  false;
    
    // 중복확인 버튼 클릭
    dupIdCheckEl.onclick = function() {
    	clickDup  = true
		// 비동기로 id로 oracle 에 조회를 한다
		let  url  = '/dupIdCheck/' +  useridEl.value  // RestController 주소		
		fetch(url)
    	 .then( response => response.text()  )
    	 .then( data => {
    		 console.log(data)
    		 // alert(data)
    		 msgEl.innerHTML = data;
			 const   bEl  =  document.querySelector('#msg>b')
    		 console.dir(bEl.classList)
    		 if( bEl.classList[0] == 'green') {
    			 dupOk   =  true;
    		 }
   			 //alert(dupOk)
    	 } )
    	 .catch(error => console.log(error))	    	
    }
    
    // 중복확인2 클릭
    dupIdCheck2El.onclick = function() {
    	clickDup  = true
		// 비동기로 id로 oracle 에 조회를 한다
		let  url  = '/dupIdCheck2/' +  useridEl.value  // RestController 주소
		let  msg  = '';
		fetch(url)
    	 .then( response => response.json()  )
    	 .then( user  => {   // 사용가능
    		 console.log(user)
    		 msg = '<b class="red">'
    		       + user.userid
    		       + '는 사용불가능아이디</b>'
    		 msgEl.innerHTML = msg;
    	  } )
    	 .catch(error => {   // 사용불가능
    		 console.log(error)
    		 msg = '<b class="green">'
    		       + useridEl.value
    		       + '는 사용가능아이디</b>'
    		 msgEl.innerHTML = msg;
    	  } )
    	 
    
    }
    
    // submit 클릭
    formEl.addEventListener('submit', function(e) {
    	    	
    	// 아이디체크
    	if( useridEl.value.trim().length < 3 || 
    		useridEl.value.trim().length > 12	) {
    		alert('아이디는 3~12자리 사이입니다')
    		useridEl.focus();
    		chkOk = false;
    	}
    	
    	// 비밀빈호입력
    	if( pwd1El.value.trim().length == 0	) {
    		alert('비밀번호를 입력하세요')
    		pwd1El.focus()
    		chkOk = false;
    	}
    	
    	// 비밀빈호확인입력
    	if( pwd2El.value.trim().length == 0	) {
    		alert('비밀번호 확인를 입력하세요')
    		pwd2El.focus()
    		chkOk = false;
    	}
    	
    	// 비밀번호 == 비밀번호확인
    	if( pwd1El.value.trim() != pwd2El.value.trim()	) {
    		alert('비밀번호와 비밀번호 확인이 다릅니다')
    		pwd2El.focus()
    		chkOk = false;
    	}
    	
    	// 이름체크
    	if( usernameEl.value.trim().length == 0	) {
    		alert('이름을 입력하세요')
    		usernameEl.focus()
    		chkOk = false;
    	}
    	
    	// 중복확인 성공 체크
    	if( clickDup == false ) {
    		alert('중복확인을 하지 않았습니다')
    		chkOk = false;
    	}    	
    	
    
    	if( chkOk == false  ) {
    		e.preventDefault();
    		e.stopPropagation();
    	} 
    })
  
  </script>
  
</body>
</html>







