<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>serverpage</title>
</head>
<body>
<%!
  Connection conn;
  Statement stmtInsert;
  String rno,dt,uid,pw,jttl,qual,yop,javase,javaee,python,dotnet,exp;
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
   rno=request.getParameter("txtRno");
   dt=request.getParameter("dt");
   uid=request.getParameter("txtuid");
   pw=request.getParameter("pwuser");
   jttl=request.getParameter("cmbjtitle");
   qual=request.getParameter("cmbqual");
   yop=request.getParameter("cmbyop");
   javase=request.getParameter("cbJava");
   javaee=request.getParameter("cbjee");
   python=request.getParameter("cbpython");
   dotnet=request.getParameter("cbnet");
   exp=request.getParameter("txtExp");
   try{
   stmtInsert=conn.createStatement();
   stmtInsert.executeUpdate("insert into erp_tblapplication values('"+rno+"','"+dt+"','"+uid+"','"+pw+"','"+jttl+"','"+qual+"','"+yop+"','"+javase+"','"+javaee+"','"+python+"','"+dotnet+"','"+exp+"')");  
   out.println("Your Application submitted successfully");
   }
   catch(SQLException ex){
	   out.println("Your Submission failed ; Try again later : "+ex);
   }
 %>
 </body>
  </html>