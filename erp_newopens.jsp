<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>serverpage</title>
</head>
<body>
<%!
  Connection conn;
  Statement stmtInsert;
  String cname,jtitle,rqual,dtop,dtcl,salary;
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
   cname=request.getParameter("cmbcname");
   jtitle=request.getParameter("cmbjtitle");
   rqual=request.getParameter("cmbqual");
   dtop=request.getParameter("dtDop");
   dtcl=request.getParameter("dtDcl");
   salary=request.getParameter("txtsalary");
   try{
   stmtInsert=conn.createStatement();
   stmtInsert.executeUpdate("insert into erp_tblnewopen values('"+cname+"','"+jtitle+"','"+rqual+"','"+dtop+"','"+dtcl+"','"+salary+"')");  
   out.println("Your Registration completed successfully");
   }
   catch(SQLException ex){
	   out.println("Your Registration failed ; Try again later : "+ex);
   }
 %>
 </body>
  </html>