<%@page language="java" import="java.sql.*"%>
<%!
  Connection conn;
  Statement stmtselect;
  ResultSet rs;
  String cname;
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
  <title>NEW OPENINGS</title>
  <style type="text/css">
 input[type="text"],[type="email"],select,[type="date"]{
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
	<script language="javascript">
	function goback(){
	window.close();
	}
  </script>
  </head>
  <body bgcolor = "yellow">
  <table width="100%">
      <tr height="70" bgcolor="maroon">
	  	  <td width="70" align="center"><img src="back.jpeg" width="30px" height="30px" onclick="goback()"></td>
	     <td align="center" valign="middle">
		   <font color="white" size="6">E-Recruitment Portal</font>
		 </td>
	  </tr>
  </table>
  <form name="f3" action="erp_newopens.jsp" method="get">
  <center>
  <font face="copperplate gothic" color="red" size= "6">New Openings</font>
  <br><br>
  <table width = "600" border = "0">
     <tr>
	 <td>Company Name :</td>
	 <td>
	   <select name = "cmbcname">
	          <option value="">-Select-</option>
			  
		<%
		doConnect();
	try{
      stmtselect=conn.createStatement();
      rs=stmtselect.executeQuery("select * from erp_tblcompany");
      while(rs.next()){
        cname=rs.getString("cname");
        %>		
	     
<option value="<%=cname%>"><%=cname%></option>
 <%
	  }
	}
	catch(SQLException ex){
		out.println("Error");
	}
  %>
  </select><br>
	 </td>
	 </tr>
	 <tr>
	 <td>Job Title :</td>
	 <td><select name = "cmbjtitle">
	          <option value="">-Select-</option>
			  <option value="Software Developer">Software Developer</option>
			  <option value="Network Administrator">Network Administrator</option>
			  <option value="System Administrator">System Administrator</option>
			  <option value="Cloude Engineer">Cloude Engineer</option>
	     </select>
		 </td>
	 </tr>
	 <tr>
	 <td>Required Qualification :</td>
	 <td><select name = "cmbqual">
	          <option value="">-Select-</option>
			  <option value="Cloude Computing">Cloude Computing</option>
			  <option value="Devops">Devops</option>
			  <option value="Data Analysis">Data Analysis</option>
			  <option value="Cyber Security">Cyber Security</option>
	     </select></td>
	 </tr>
	 <td>Date of Openings :</td>
	  <td><input type = "date" name = "dtDop" title="Enter your Date of Openings" autocomplete="on" placeholder="Enter your Date of Openings"></td>
	  </tr>
	  <tr>
	  <td>Date of Closing :</td>
	  <td><input type = "date" name = "dtDcl" title="Enter your Date of Closing" autocomplete="on" placeholder="Enter your Date of Closing"></td>
	  <tr>
	 <td>Salary(Monthly) :</td>
	 <td><input type = "text" name = "txtsalary" title="Enter your Monthly Salary" required autocomplete="on" placeholder="Enter your Monthly Salary"><font color="red">*</font></td><br>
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
	 