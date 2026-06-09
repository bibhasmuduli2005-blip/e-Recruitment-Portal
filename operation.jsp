<html>
 <head>
 <title>Operation</title>
 <script language="javascript">
  function hilight(tid){
   tid1=document.getElementById(tid);
   tid1.style.backgroundcolor="red";
   }
   function normal(tid){
    tid1=document.getElementById(tid);
	tid1.style.backgroundcolor="cyan";
	}
	</script>
	</head>
	<body>
	<table width="180">
	<tr>
	  <td id="comp" onmouseover="hilight('comp')" onmouseout="normal('comp')">
	  <a href="erp_companyc.html">Company Information</a>
	  </td>
	  </tr>
	  <tr>
	  <td id="newopen" onmouseover="hilight('newopen')" onmouseout="normal('newopen')">
	  <a href ="erp_newopen.jsp">NewOpening Info</a>
</td>
</tr>
<tr>
<td id ="regd" onmouseover="hilight('regd')" onmouseout="normal('regd')">
<a href="erp_userc.html">New User Registration</a>
</td>	
</tr>
<tr>
<td id="app" onmouseover="hilight('app')" onmouseout="normal('app')">
<a href="erp_application.jsp">Application</a>
</td>
</tr>
</table>
</body>
</html>