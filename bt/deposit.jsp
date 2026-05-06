<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Deposit</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
<div class="box">

<h2>Deposit Amount</h2>

<form method="post">
Enter Amount: <input type="number" name="amt" required><br><br>
<input type="submit" value="Deposit">
</form>

<%
String amtStr = request.getParameter("amt");

if(amtStr != null){
    int amt = Integer.parseInt(amtStr);

    Integer bal = (Integer) session.getAttribute("balance");
    bal = bal + amt;

    session.setAttribute("balance", bal);
%>
    <p>Deposited: ₹ <%= amt %></p>
    <p>New Balance: ₹ <%= bal %></p>
<%
}
%>

<br>
<a href="home.jsp">Back to Home</a>

</div>
</body>
</html>