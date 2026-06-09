<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>serverpage</title>
</head>
<body>
<%!
  Connection conn;
  Statement stmtInsert;
  String fname,gender,dob,phno,mail,uid,pwuser;
   public void doConnect(){
	try{
	Class.forName("com.mysql.jdbc.Driver");
	}
	catch(ClassNotFoundException ex){
		System.out.println("Unable to load driver");
	}
	try{
    conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/erpdb","root","root");
    }
    catch(SQLException ex){
      System.out.println("Unable to connect");
	}
   }	
 %>
 <%
   doConnect();
   fname=request.getParameter("txtfname");
   gender=request.getParameter("rdGender");
   dob=request.getParameter("dtDob");
   phno=request.getParameter("txtph");
   mail=request.getParameter("mail");
   uid=request.getParameter("txtuid");
   pwuser=request.getParameter("pwuser");
   try{
   stmtInsert=conn.createStatement();
   stmtInsert.executeUpdate("insert into erp_tbluser values('"+fname+"','"+gender+"','"+dob+"','"+phno+"','"+mail+"','"+uid+"','"+pwuser+"')");  
   out.println("Your Registration completed successfully");
   }
   catch(SQLException ex){
	   out.println("Your Registration failed ; Try again later : "+ex);
   }
 %>
 </body>
  </html>