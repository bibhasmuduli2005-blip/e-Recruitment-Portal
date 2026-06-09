<%@page language="java" import="java.sql.*"%>
<%!
  Connection conn;
  Statement stmtselect;
  ResultSet rs;
  String jtitle;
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
  <html>
  <head>
  <title>APPLICATION FORM</title>
  <style type="text/css">
 input[type="text"],[type="email"],select,[type="date"],[type="password"]{
    width:300px;
	height:30px;
	background-color:cyan;
	border-radius:6px;
	border-style:ridge;
}
.largeBtn{
	width:150px;
	height : 40px;
	background-color :maroon;
	color : white;
	border-radius :8px;
}
	</style>
  </head>
  <body bgcolor = "yellow">
  <table width="100%">
      <tr height="70" bgcolor="maroon">
	     <td align="center" valign="middle">
		   <font color="white" size="6">E-Recruitment Portal</font>
		 </td>
	  </tr>
  </table>
  <form name="f3" action="erp_applications.jsp" method="get">
  <center>
  <font face="copperplate gothic" color="red" size= "6">Application Form</font>
  <br><br>
  <table width = "800" border = "0">
  <tr>
  <td>Reference No. :</td>
  <td><input type="text" name = "txtRno" title="Enter your Ref. No." placeholder="Enter your Reference No." required autocomplete="on"><font color="red">*</font></td>
  <td rowspan ="5" colspan="2" align="center">
  </td>
  <td>Date :</td>
  <td><input type = "date" name = "dt" title="Please Enter the date" autocomplete="on" placeholder="Please enter the Date"></td>
  </tr>
  <tr>
  <td>User ID :</td>
  <td><input type = "text" name = "txtuid" title="Enter your User ID" required autocomplete="on" placeholder="Enter your Unique ID"><font color="red">*</font></td><br>
  </tr>
  <tr>
  <td>Password :</td>
  <td><input type="password" name="pwuser" placeholder="Enter your Password"><font color="red">*</font></td>
  </tr>
  <tr>
  <td>Job Title :</td>
	 <td>
	   <select name = "cmbjtitle">
	          <option value="">-Select-</option>
			  
		<%
		doConnect();
	try{
      stmtselect=conn.createStatement();
      rs=stmtselect.executeQuery("select * from erp_tblnewopen");
      while(rs.next()){
        jtitle=rs.getString("jtitle");
        %>		
	     
<option value="<%=jtitle%>"><%=jtitle%></option>
 <%
	  }
	}
	catch(SQLException ex){
		out.println("Error");
	}
  %>
  </tr>
  </td>
  </tr>
  <tr>
  <td>Qualification :</td>
  <td><select name = "cmbqual">
	          <option value="">-Select-</option>
			  <option value="BCA">BCA</option>
			  <option value="IST">IST</option>
			  <option value="MCA">MCA</option>
			  <option value="ITM">ITM</option>
	     </select>
		 </td>
  </tr>
  <tr>
  <td>Year of Passing:</td>
<td><select name = "cmbyop">
	          <option value="">-Select-</option>
			  <option value="2021">2021</option>
			  <option value="2022">2022</option>
			  <option value="2023">2023</option>
			  <option value="2024">2024</option>
	     </select>
		 </td>  </tr>
  <tr>
  <td>Technology Known:</td>
  <td><input type = "checkbox" name = "cbJava" value="Yes"> Java  <br>
      <input type = "checkbox" name = "cbjee" value="Yes"> Java EE <br>
	  <input type = "checkbox" name = "cbpython" value="Yes">Python <br>
	  <input type = "checkbox" name = "cbnet" value="Yes"> .Net <br>
	  </td>
  </tr>
  <tr>  
  <td>Experience :</td> 
  <td><textarea name = "txtExp" rows="4" cols="30"></textarea></td>
  </tr>
       </table>
	 <br><br>
     <input type = "Submit" name = "btnsub" value = "Submit" class="largeBtn">
     <input type = "Reset" name = "btnres" value = "Reset" class="largeBtn"><br><br><br>
	 <table width="100%">
      <tr height="70" bgcolor="maroon">
	     <td align="center" valign="middle">
		   <font color="white" size="6">Designed by Bibhas</font>
		 </td>
	  </tr>
  </table>
	 </form>
  </center>
  </body>
 </html>  