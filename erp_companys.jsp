<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>serverpage</title>
</head>
<body>
<%!
  Connection conn;
  Statement stmtInsert;
  String regno,cname,hcom,loc,city,state,phno,mail;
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
   regno=request.getParameter("txtRegNo");
   cname=request.getParameter("txtCname");
   hcom=request.getParameter("txthoc");
   loc=request.getParameter("txtloc");
   city=request.getParameter("txtcity");
   state=request.getParameter("cmbstate");
   mail=request.getParameter("mail");
   phno=request.getParameter("txtPno");
   try{
   stmtInsert=conn.createStatement();
   stmtInsert.executeUpdate("insert into erp_tblcompany values('"+regno+"','"+cname+"','"+hcom+"','"+loc+"','"+city+"','"+state+"','"+mail+"','"+phno+"')");  
   out.println("Your Registration completed successfully");
   }
   catch(SQLException ex){
	   out.println("Your Registration failed ; Try again later : "+ex);
   }
 %>
 </body>
  </html>