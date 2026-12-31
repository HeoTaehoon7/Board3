<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Bootstrap demo</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">

<link rel="icon" type="image/ico"  href="/images/favicon.ico">
<link href="/css/common.css" rel="stylesheet" />

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js" integrity="sha384-oBqDVmMz9ATKxIep9tiCxS/Z9fNfEXiDAYTujMAeBAsjFuCZSmKbSSUnQlmh/jp3" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js" integrity="sha384-cuYeSxntonz0PPNlHhBs68uyIAVpIIOZZ5JqeqvYYIcEL727kskC66kF92t6Xl2V" crossorigin="anonymous"></script>

<style>
   #table {
     margin-bottom: 150px;
     td {
     	text-align : center;
     	/* padding    : 10px; */
     	border  :  1px solid  silver;
     	
     	&:nth-of-type(1) {
     	    width      : 150px;
     	    background : #aaa;
     	    color      : white;
     	    font-weight: bold;     	    
     	} 
     	&:nth-of-type(2) {
     	    width: 250px;
     	} 
     	&:nth-of-type(3) {
     	    width: 150px;
     	    background : #aaa;
     	    color      : white;
     	    font-weight: bold;
     	} 
     	&:nth-of-type(4) {
     	    width: 250px;
     	} 
     }
     
     tr:nth-of-type(3) > td:nth-of-type(2) {
        text-align: left;
     }
     
     tr:nth-of-type(4) > td:nth-of-type(2) {
        text-align: left;
        height:  300px;
        vertical-align: baseline;   /* top */
     }  
     
     tr:last-of-type > td {
     	background: #ffffff;
     	color     : black;  
     	a { text-decoration : none; }
     }
     
   }
  
</style>

</head>
<body>
  <main>
    <!-- 메뉴 리스트 -->
    <%@include file="/WEB-INF/include/menus.jsp" %> 
  
    <h2>${ menu_id } 게시글 보기</h2>
     <table id="table">
       <tr>
         <td>글번호</td>
         <td>${ board.idx }</td>
         <td>조회수</td>
         <td>${ board.hit }</td>
       </tr>
       <tr>
         <td>작성자</td>
         <td>${ board.writer  }</td>
         <td>작성일</td>
         <td>${ board.regdate }</td>
       </tr>
       <tr>
         <td>제목</td>
         <td colspan="3">${ board.title }</td>     
       </tr>
       <tr>
         <td>내용</td>
         <td colspan="3">${ board.content }</td>     
       </tr>
      
       <tr>
         <td colspan="4">
     	   <a href="/Board/WriteForm?menu_id=${menu_id}" 
     	      class="btn btn-primary">새글 쓰기</a>	
     	   <a href="/Board/UpdateForm?menu_id=${menu_id}&idx=${board.idx}"
     	      class="btn btn-warning">수정</a>	
     	   <a href="/Board/Delete?menu_id=${menu_id}&idx=${board.idx}"
     	      class="btn btn-danger">삭제</a>	
     	   <a href="/Board/List?menu_id=${menu_id}"
     	      class="btn btn-info">목록</a>	
     	   <a href="/"
     	      class="btn btn-success">Home</a>	
         </td>          
       </tr>
   
     </table>  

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







