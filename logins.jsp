<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>login</title>
</head>
<body>
<%!
   String unm,pwd;
   Connection conn;
   Statement stmt1;
   ResultSet rs1;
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
   unm=request.getParameter("txtuname");
   pwd=request.getParameter("txtpword");
   doConnect();
   try{
     stmt1=conn.createStatement();
	 rs1=stmt1.executeQuery("select * from erp_tbluser where uid='"+unm+"' and pwrd='"+pwd+"'");
	 if(rs1.next()){
	 %>
	 <script language="javascript">
	 window.location="menu.jsp";
	 </script>
	 <%
	 }
	 else{
	   out.println("Invalid user");
	   }
	   }
	   catch(SQLException ex){
	   out.println("Error");
	   }
	   %>
	   </body>
	   </html>
   