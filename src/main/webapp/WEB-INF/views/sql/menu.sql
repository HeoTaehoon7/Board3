-- Oracle 계정 생성   spring/1234
PS C:\Windows\system32> cd \
PS C:\> docker exec -it oracle21c bash
bash-4.4$ sqlplus / as sysdba
SQL>  ALTER SESSION SET "_ORACLE_SCRIPT"=true;
SQL>  CREATE USER SPRING IDENTIFIED BY 1234;
SQL>  GRANT CONNECT, RESOURCE TO SPRING;
SQL>  ALTER USER SPRING DEFAULT TABLESPACE USERS QUOTA UNLIMITED ON USERS;

-- MENUS 테이블 생성
SQLDEVELOPER 로 접속

CREATE TABLE  MENUS 
(
	MENU_ID    VARCHAR2(6)  PRIMARY  KEY  -- 메뉴아이디   
  , MENU_NAME  VARCHAR2(30)               -- 메뉴이름
  , MENU_SEQ   NUMBER(6)                  -- 메뉴순서		
) ;

INSERT INTO  MENUS VALUES ('MENU01', 'HTML',       1);
INSERT INTO  MENUS VALUES ('MENU02', 'CSS',        2);
INSERT INTO  MENUS VALUES ('MENU03', 'JAVASCRIPT', 3);
COMMIT;

-- USERS 테이블 생성
--회원정보
-- 사용자아이디   문자(12) 기본키
-- 사용자비밀번호 문자(12) 필수
-- 사용자 이름    문자(30) 필수
-- 이메일         문자(320)
-- 포인터         숫자(8)   기본값 1000
-- 가입일         날짜      기본값 SYSDATE
CREATE TABLE TUSER 
(
    USERID    VARCHAR2(12) PRIMARY KEY
  , PASSWD    VARCHAR2(12) NOT NULL
  , USERNAME  VARCHAR2(30) NOT NULL
  , EMAIL     VARCHAR2(320)
  , UPOINT    NUMBER(8)    DEFAULT 1000
  , REGDATE   DATE         DEFAULT SYSDATE
);

-- 한줄 추가
INSERT INTO TUSER (
    USERID,
    PASSWD,
    USERNAME,
    EMAIL
) VALUES ( 
    'admin',
    '1234',
    '관리자',
    'admin@green.com'
);

-- 목록 조회 : 정렬포함
SELECT
    USERID,
    PASSWD,
    USERNAME,
    EMAIL,
    UPOINT,
    REGDATE
FROM
    TUSER
ORDER BY  REGDATE  DESC;    
    
-- 한명만 조회  - PRIMARY KEY  
SELECT
    USERID,
    PASSWD,
    USERNAME,
    EMAIL,
    UPOINT,
    REGDATE
FROM
    TUSER
WHERE
    USERID = 'admin'
;

UPDATE TUSER
SET
     PASSWD  = '1234'
    , EMAIL  = 'admin@green.com' 
    , UPOINT = UPOINT + 10
WHERE
    USERID      = 'admin'
    AND PASSWD  = '1234'
;    
COMMIT;

----------------------------------
--멀티 게시판
---------------------------------
CREATE  TABLE   BOARD 
(
     IDX          NUMBER(8, 0)   PRIMARY KEY  -- 글번호 기본키 자동증가
   , MENU_ID      VARCHAR2(6)
      REFERENCES  MENUS ( MENU_ID )
   , TITLE        VARCHAR2(400 BYTE)  NOT NULL
   , CONTENT      VARCHAR2(4000 BYTE)   	
   , WRITER       VARCHAR2(12)
   , REGDATE      DATE                DEFAULT SYSDATE
   , HIT          NUMBER(6, 0)        DEFAULT 0
);

-- 번호 자동증가
-- 1) 번 방법 : SEQUENCE 객체(번호자동발긊기)를 사용한다 : ORACLE, MSSQL
           IDX INT AUTO_INCREMENT : MYSQL, MARIADB
           IDX INT IDENTITY(1,1)  : MSSQL

-- 2) 번 방법 : SQL 문으로 처리 - SUBQUERY
 INSERT BOARD
   VALUES ((SELECT NVL(MAX(IDX),0) + 1 FROM BOARD, '제목', ... )

CREATE SEQUENCE  SEQ_IDX ;

값을 가져올뗴
  SELECT SEQ_IDX.NEXTVAL FROM DUAL; -- 새번호
  SELECT SEQ_IDX.CURRVAL FROM DUAL; -- 현재번호

----------------------------------------------------------
-- 게시글  추가
INSERT INTO BOARD (
    IDX,
    MENU_ID,
    TITLE,
    CONTENT,
    WRITER,
    REGDATE,
    HIT
) VALUES ( 
   SEQ_IDX.NEXTVAL,
   #{  menu_id  },
   #{  title    },
   #{  content  },
   #{  writer   },
   SYSDATE,
   0
  );
  -----------------------------
  게시글 삭제
  DELETE 
     FROM BOARD
  WHERE
     IDX = #{ idx }
     
 ---------------------------------
 게시글 수정
 UPDATE
    BOARD
  SET
    MENU_ID = #{ menu_id },
    TITLE   = #{ title   },
    CONTENT = #{ content }
  WHERE
    IDX     = #{ idx }
    
--------
 게시글 조회
 SELECT
    IDX,
    MENU_ID,
    TITLE,
    CONTENT,
    WRITER,
    REGDATE,
    HIT
 FROM
    BOARD
 WHERE
   IDX  =  #{ idx  }
 
 
 -----
 게시글 목록
 SELECT
    IDX,
    MENU_ID,
    TITLE, 
    WRITER,
    REGDATE,
    HIT
 FROM
    BOARD
 ORDER BY 
    IDX  DESC
 
 













