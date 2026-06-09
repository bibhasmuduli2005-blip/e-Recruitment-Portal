<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>COMPANY REPORT</title>
</head>
<body bgcolor = "cyan">
<%!
  Connection conn;
  Statement stmtView;
  ResultSet rs;
  String regno,cname,hcom,loc,city,state,phno,mail;
  int slno;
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
<center><h1>COMPANY INFORMATION</center>
<blockquote>
<font color="red" size=5>Genuine Recruiter</font><br>
<font color="black" size=4>Madhupatna</font><br>
<font color="black" size=4>Cuttack-753010</font><br>
<font color="black" size=4>Odisha</font>
</font>
</blockquote>
<center>
<table width="95%" border="0">
  <tr bgcolor="maroon" align="left" height="30">
    <th><font  color="white">SL. No</font></th>
  <th><font  color="white">Regd. No.</font></th>
  <th><font  color="white">Companyname</font></th>
  <th><font  color="white">Headofcompany</font></th>
  <th><font  color="white">Locality</font></th>
  <th><font  color="white">City</font></th>
  <th><font  color="white">State</font></th>
  <th><font  color="white">Phone No.</font></th>
  <th><font  color="white">Mailid</font></th>
  </tr>
  <%
  doConnect();
  try{
	  stmtView=conn.createStatement();
	  rs=stmtView.executeQuery("select * from erp_tblcompany");
	  slno=1;
	  while(rs.next()){ 
	    regno=rs.getString("regno");
		cname=rs.getString("cname");
		hcom=rs.getString("headcomp");
		loc=rs.getString("locality");
		city=rs.getString("city");
		state=rs.getString("state");
		phno=rs.getString("phoneno");
		mail=rs.getString("mailid");
		if(slno%2==1)
			out.println("<tr bgcolor=#ccddcc>");
		else
			out.println("<tr>");
	%>
	<td align="center"><%=slno%></td>
	<td><%=regno%></td>
	<td><%=cname%></td>
	<td><%=hcom%></td>
	<td><%=loc%></td>
	<td><%=city%></td>
	<td><%=state%></td>
	<td><%=phno%></td>
	<td><%=mail%></td>
	</tr>
	<%
	slno+=1;
	  }
  }
  catch(SQLException ex){
	  out.println("Error"+ex);
  }
  %>
  </table>
  <hr color="red" size="2" width="95%" align="center">
  </center>
  </body>
  </html>
	
		