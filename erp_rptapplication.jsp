<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>APPLICATION FORM</title>
</head>
<body bgcolor = "cyan">
<%!
  Connection conn;
  Statement stmtView;
  ResultSet rs;
  String rno,dt,uid,pw,jttl,qual,yop,javase,javaee,python,dotnet,exp;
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
<center><h1>Application Form</center>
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
  <th><font  color="white">Ref. No.</font></th>
  <th><font  color="white">Date</font></th>
  <th><font  color="white">UID</font></th>
  <th><font  color="white">Password</font></th>
  <th><font  color="white">Job Title</font></th>
  <th><font  color="white">Qualification</font></th>
  <th><font  color="white">Yrofpass</font></th>
  <th><font  color="white">JavaSE</font></th>
  <th><font  color="white">JavaEE</font></th>
  <th><font  color="white">Python</font></th>
  <th><font  color="white">DotNet</font></th>
  <th><font  color="white">Exp</font></th>
  </tr>
  <%
  doConnect();
  try{
	  stmtView=conn.createStatement();
	  rs=stmtView.executeQuery("select * from erp_tblapplication");
	  slno=1;
	  while(rs.next()){ 
	    rno=rs.getString("refno");
		dt=rs.getString("date");
		uid=rs.getString("uid");
		pw=rs.getString("pw");
		jttl=rs.getString("jtitle");
		qual=rs.getString("qual");
		yop=rs.getString("yop");
		javase=rs.getString("javase");
		javaee=rs.getString("javaee");
		python=rs.getString("python");
		dotnet=rs.getString("dotnet");
		exp=rs.getString("exp");

	%>
	<tr>
	<td align="center"><%=slno%></td>
	<td><%=rno%></td>
	<td><%=dt%></td>
	<td><%=uid%></td>
	<td><%=pw%></td>
	<td><%=jttl%></td>
	<td><%=qual%></td>
	<td><%=yop%></td>
	<td><%=javase%></td>
	<td><%=javaee%></td>
	<td><%=python%></td>
	<td><%=dotnet%></td>
	<td><%=exp%></td>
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
	
		