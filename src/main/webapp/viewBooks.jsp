<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>View Books</title>

<style>
body{
    margin:0;
    font-family: Arial;
    background: linear-gradient(to right, #74ebd5, #9face6);
    padding:20px;
}

.container{
    background:white;
    padding:20px;
    border-radius:12px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#3498db;
    color:white;
    padding:10px;
}

td{
    padding:10px;
    border-bottom:1px solid #ddd;
}

.out{
    color:red;
    font-weight:bold;
}
</style>

</head>

<body>

<div class="container">

<h2>Book List</h2>

<table>
<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Author</th>
    <th>ISBN</th>
    <th>Total Copies</th>
    <th>Available</th>
</tr>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM books");

while(rs.next()){
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getString("author")%></td>
    <td><%=rs.getString("isbn")%></td>
    <td><%=rs.getInt("total_copies")%></td>

    <td>
        <% if(rs.getInt("available_copies") > 0){ %>
            <%=rs.getInt("available_copies")%>
        <% } else { %>
            <span class="out">Out of Stock</span>
        <% } %>
    </td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>