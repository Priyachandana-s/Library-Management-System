<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Overdue Books</title>

<style>
body{
    margin:0;
    font-family: 'Segoe UI', sans-serif;
	background: #5dade2;
}

body::after{
    content: "";
    position: fixed;
    bottom: 0;
    right: 0;
    width: 300px;
    height: 300px;
    background: url("https://cdn-icons-png.flaticon.com/512/2232/2232688.png") no-repeat center;
    background-size: contain;
    opacity: 0.08;   /* VERY IMPORTANT */

}

/* Container */
.container{
    width:85%;
    margin:60px auto;
    background:#ffffff;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 35px rgba(0,0,0,0.2);
}

/* Title */
h2{
    text-align:center;
    margin-bottom:25px;
    font-size:26px;
    color:#333;
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    border-radius:10px;
    overflow:hidden;
}

/* Header */
th{
    background: linear-gradient(to right, #ff512f, #dd2476);
    color:white;
    padding:14px;
    font-size:15px;
    letter-spacing:0.5px;
}

/* Data */
td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #eee;
}

/* Zebra rows */
tr:nth-child(even){
    background:#fafafa;
}

/* Hover */
tr:hover{
    background:#ffe9f0;
    transition:0.3s;
}

/* Fine highlight */
.fine{
    color:#e74c3c;
    font-weight:bold;
    font-size:15px;
}

/* Back button */
.back{
    display:block;
    text-align:center;
    margin-top:20px;
    font-weight:bold;
    color:#6c3483;
    text-decoration:none;
}
</style>

</head>

<body>

<div class="container">

<h2>⚠ Overdue Books & Fine Details</h2>

<table>
<tr>
    <th>Book</th>
    <th>Member</th>
    <th>Issue Date</th>
    <th>Return Date</th>
    <th>Fine (₹)</th>
</tr>

<%
try {
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(
    	    "SELECT b.title, m.name, t.issue_date, t.return_date, " +
    	    "CASE " +
    	    "WHEN t.return_date IS NULL " +
    	    "THEN GREATEST(DATEDIFF(CURDATE(), t.issue_date) - 7, 0) * 10 " +
    	    "ELSE GREATEST(DATEDIFF(t.return_date, t.issue_date) - 7, 0) * 10 " +
    	    "END AS fine " +
    	    "FROM transactions t " +
    	    "JOIN books b ON t.book_id = b.id " +
    	    "JOIN members m ON t.member_id = m.id " +
    	    "WHERE " +
    	    "(t.return_date IS NULL AND DATEDIFF(CURDATE(), t.issue_date) > 7) " +
    	    "OR " +
    	    "(t.return_date IS NOT NULL AND DATEDIFF(t.return_date, t.issue_date) > 7)"
    	);

    boolean found = false;

    while(rs.next()){
        found = true;
%>

<tr>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getDate("issue_date")%></td>
    <td>
        <%= rs.getDate("return_date") == null ? "Not Returned" : rs.getDate("return_date") %>
    </td>
    <td class="fine">₹ <%=rs.getInt("fine")%></td>
</tr>

<%
    }

    if(!found){
%>
<tr>
    <td colspan="5">🎉 No overdue books!</td>
</tr>
<%
    }

} catch(Exception e){
    e.printStackTrace();
}
%>

</table>

<a class="back" href="admin.jsp">⬅ Back to Dashboard</a>

</div>

</body>
</html>