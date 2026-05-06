<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Withdraw</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
<div class="box">

<h2>Withdraw Amount</h2>

<form method="post">
Enter Amount: <input type="number" name="amt" required><br><br>
<input type="submit" value="Withdraw">
</form>

<%
String amtStr = request.getParameter("amt");

if(amtStr != null){
    int amt = Integer.parseInt(amtStr);

    Integer bal = (Integer) session.getAttribute("balance");

    if(amt <= bal){
        bal = bal - amt;
        session.setAttribute("balance", bal);
%>
        <p>Withdrawn: ₹ <%= amt %></p>
        <p>Remaining Balance: ₹ <%= bal %></p>
<%
    } else {
%>
        <p style="color:red;">Insufficient Balance!</p>
<%
    }
}
%>

<br>
<a href="home.jsp">Back to Home</a>

</div>
</body>
</html>