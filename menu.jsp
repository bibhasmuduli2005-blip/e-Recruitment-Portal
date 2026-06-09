<html>
 <head>
 <title>Menu</title>
  <script language="javascript">
  function hilight(tid){
  tid1=document.getElementById(tid);
  tid1.style.backgroundColor="red";
  }
  function normal(tid){
  tid1=document.getElementById(tid);
  tid1.style.backgroundColor="cyan";
  }
  
  function showOperation(sid){
	  sid1=document.getElementById(sid);
	  sid1.src="operation.html";
  }
  function showInformation(sid){
	  sid1=document.getElementById(sid);
	  sid1.src="information.html";
  }
  
</script>
<script language="javascript">
    var pics=new Array("p1.jpg","p2.avif","p3.webp","p4.jpeg");
	var i;
	i=0;
	function slideshow(){
		document.f1.imgphoto.src=pics[i];
		i=i+1;
	if(i>=4)
	    i=0;
	setTimeout("slideshow()",2000);
	}
	function slideshow1(){
		alert("22");
	}
</script>
</head>
  <body onload="slideshow()">
  <table width="100%" border="0">
   <tr height="70" bgcolor="blue">
     <td align="center">
	  <font color="white" size="5">e-Recruitment Portal</font>
	 </td>
   </tr>
   </table>
   <form name="f1">
  <table width="100%">                                              
  <tr height="30" bgcolor="cyan" align="center">
    <td id="about" onmouseover="hilight('about')" onmouseout="normal('about')"><a href="about.html" target="_blank" style="text-decoration:none;">About</a></td>
    <td id="search" onmouseover="hilight('search')" onmouseout="normal('search')"><a href="erp_rptnewopen.jsp" target="_blank" style="text-decoration:none;">Search</a></td>
	<td id="reach" onmouseover="hilight('reach')" onmouseout="normal('reach')"><a href="reachus.html" target="_blank" style= "text-decoration:none;">Reachus</a></td>
    <td id="opr" onmouseover="hilight('opr')" onmouseout="normal('opr')" onclick="showOperation('subarea')">Operation</td>
    <td id="info" onmouseover="hilight('info')" onmouseout="normal('info')" onclick="showInformation('subarea')">Information</td>
    <td id="log" onmouseover="hilight('log')" onmouseout="normal('log')"><a href="index.html" target="_blank" style="text-decoration:none;">Log Out</a></td>
	</tr>
	</table>
	<table width="100%" height="350">
	<tr height="350">
     <td width="15%" valign="top">
	 <iframe id="subarea" src="" height="350" width="200">
	 </iframe>
	 </td>
	 <td width="85%"><img src="photo.jpg" name="imgphoto" width="1050" height="450"></td>
	 </tr>
	 </table>
	 </form>
	 <table width="100%">
	 <tr height="70" bgcolor="blue">
	 <td align="center">
	 <font color="white" size="4"> Designed and Developed by Bibhas</font>
	  </td>
	  </tr>
	  </table>
	  </body>
	  </html>