<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>USER INFO</title>
</head>
<body bgcolor = "cyan">
<%!
  Connection conn;
  Statement stmtView;
  ResultSet rs;
  String fname,gender,dob,phno,mail,uid,pwuser;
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
<center><h1>USER INFORMATION</center>
<blockquote>
<font color="black" size=4</font>Genuine Registration<br>
<font color="black" size=4</font>Madhupatna</font><br>
<font color="black" size=4</font>Cuttack-753010</font><br>
<font color="black" size=4</font>Odisha</font>
</font>
</blockquote>
<center>
<table width="95%" border="0">
  <tr bgcolor="maroon" align="left" height="30">
  <th><font  color="white">SL. No</font></th>
  <th><font  color="white">Full Name</font></th>
  <th><font  color="white">Gender</font></th>
  <th><font  color="white">D.O.B</font></th>
  <th><font  color="white">PhNo.</font></th>
  <th><font  color="white">Email</font></th>
  <th><font  color="white">Uid</font></th>
  <th><font  color="white">password</font></th>
  </tr>
  <%
  doConnect();
  try{
	  stmtView=conn.createStatement();
	  rs=stmtView.executeQuery("select * from erp_tbluser");
	  slno=1;
	  while(rs.next()){ 
	    fname=rs.getString("fname");
		gender=rs.getString("gender");
		dob=rs.getString("dob");
		phno=rs.getString("phno");
		mail=rs.getString("mail");
		uid=rs.getString("uid");
		pwuser=rs.getString("pwrd");
		pwuser="********";
	%>
	<tr>
	<td align="center"><%=slno%></td>
	<td><%=fname%></td>
	<td><%=gender%></td>
	<td><%=dob%></td>
	<td><%=phno%></td>
	<td><%=mail%></td>
	<td><%=uid%></td>
	<td><%=pwuser%></td>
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
	
		