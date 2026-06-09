<%@page language="java" import="java.sql.*"%>
<html>
<head>
<title>NEW OPENINGS</title>
</head>
<body bgcolor = "cyan">
<%!
  Connection conn;
  Statement stmtView;
  ResultSet rs;
  String cname,jttl,rqual,doop,dcl,sal;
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
<center><h1>NEW OPENINGS</center>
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
  <th><font  color="white">Companyname</font></th>
  <th><font  color="white">Jobtitle</font></th>
  <th><font  color="white">Req.Qual.</font></th>
  <th><font  color="white">DateofOpening</font></th>
  <th><font  color="white">DateofCloseing</font></th>
  <th><font  color="white">Salary</font></th>
  </tr>
  <%
  doConnect();
  try{
	  stmtView=conn.createStatement();
	  rs=stmtView.executeQuery("select * from erp_tblnewopen");
	  slno=1;
	  while(rs.next()){ 
	    cname=rs.getString("cname");
		jttl=rs.getString("jtitle");
		rqual=rs.getString("rqual");
		doop=rs.getString("dtopen");
		dcl=rs.getString("dtclose");
		sal=rs.getString("salary");
	%>
	<tr>
	<td align="center"><%=slno%></td>
	<td><%=cname%></td>
	<td><%=jttl%></td>
	<td><%=rqual%></td>
	<td><%=doop%></td>
	<td><%=dcl%></td>
	<td><%=sal%></td>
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
	
		