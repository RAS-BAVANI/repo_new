<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Bank Home</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
<div class="box">

<h1>Welcome to ABC Bank</h1>

<%
Integer bal = (Integer) session.getAttribute("balance");
if(bal == null){
    bal = 0;
    session.setAttribute("balance", bal);
}
%>

<h2>Balance: ₹ <%= bal %></h2>

<a href="deposit.jsp">Deposit</a><br><br>
<a href="withdraw.jsp">Withdraw</a>

</div>
</body>
</html>