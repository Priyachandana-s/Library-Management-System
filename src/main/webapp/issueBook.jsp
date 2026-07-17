<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>Issue Book</title>

<style>
body{
    margin:0;
    font-family: Arial;
    background: url('https://images.unsplash.com/photo-1521587760476-6c12a4b040da') no-repeat center center/cover;
}

.overlay{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: rgba(255,255,255,0.7);
}

.form-box{
    width:350px;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 10px 30px rgba(0,0,0,0.3);
    text-align:center;
}

h2{
    margin-bottom:20px;
}

input, select{
    width:90%;
    padding:10px;
    margin:10px 0;
    border-radius:5px;
    border:1px solid #ccc;
}

button{
    width:100%;
    padding:10px;
    background:#2ecc71;
    color:white;
    border:none;
    border-radius:5px;
    font-weight:bold;
    cursor:pointer;
}

button:hover{
    background:#27ae60;
}

a{
    display:block;
    margin-top:15px;
    color:#333;
}
</style>
</head>

<body>

<div class="overlay">

<div class="form-box">
<h2>Issue Book</h2>

<form action="issueBook" method="post">

<input type="number" name="bookId" placeholder="Enter Book ID" required>

<!-- MEMBER DROPDOWN -->
<select name="memberId" required>
<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT id, name FROM members");

while(rs.next()){
%>
<option value="<%=rs.getInt("id")%>">
<%=rs.getInt("id")%> - <%=rs.getString("name")%>
</option>
<%
}
%>
</select>

<button type="submit">Issue Book</button>

</form>

<a href="admin.jsp">Back</a>

</div>

</div>

</body>
</html>