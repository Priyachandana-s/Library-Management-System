<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Return Book</title>

<style>
body{
    margin:0;
    font-family: Arial;
    background: url('https://images.unsplash.com/photo-1512820790803-83ca734da794') no-repeat center center/cover;
}

/* OVERLAY */
.overlay{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: rgba(0,0,0,0.5);
}

/* FORM */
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

/* INPUT */
input{
    width:90%;
    padding:10px;
    margin:10px 0;
    border-radius:5px;
    border:1px solid #ccc;
}

/* BUTTON */
button{
    width:100%;
    padding:10px;
    background:#e74c3c;  /* RED for return */
    color:white;
    border:none;
    border-radius:5px;
    font-weight:bold;
    cursor:pointer;
}

button:hover{
    background:#c0392b;
}

a{
    display:block;
    margin-top:15px;
    color:#fff;
}
</style>
</head>

<body>

<div class="overlay">

    <div class="form-box">
        <h2>Return Book</h2>

        <form action="returnBook" method="post">
            <input type="number" name="bookId" placeholder="Enter Book ID" required>
            <input type="number" name="memberId" placeholder="Enter Member ID" required>

            <button type="submit">Return Book</button>
        </form>

        <a href="admin.jsp">⬅ Back</a>
    </div>

</div>

</body>
</html>