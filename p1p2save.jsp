<%@page language="java" import="java.sql.*"%>
<%!
String name,city,pno,mail;
%>
<html>
<head>
<title>serverpage</title>
</head>
<body>
<%
   name=request.getParameter("txtname");
   city=request.getParameter("txtcity");
   
 %>
 
  <form name="p1" action="p1p2save.jsp" method="get">
  <center>
  <br><br>
   <input type="hidden" name="hdnname" value="<%=name%>">
   <input type="hidden" name="hdncity" value="<%=city%>">
   <input type="hidden" name="hdncity" value="<%=city%>">
   <input type="hidden" name="hdncity" value="<%=city%>">
  <table width = "800" border = "0">
  <tr>
  <td>Phone No :</td>
  <td><input type="text" name = "txtphone"</td>
  </tr>
  <tr>
  <td>Mail id :</td>
  <td><input type = "text" name = "txtmail"</td>
  </tr></table>
     <input type = "Submit" name = "btnsub" value = "Submit" class="largeBtn">
     <input type = "Reset" name = "btnres" value = "Reset" class="largeBtn">
	 </form>
 
 </body>
  </html>