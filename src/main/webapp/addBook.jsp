<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Book</title>

    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: linear-gradient(to right, #4facfe, #00f2fe);
        }

        .form-box {
            width: 350px;
            margin: 100px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.3);
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
        }

        input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            width: 100%;
            padding: 10px;
            background: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        button:hover {
            background: #2980b9;
        }

        a {
            display: block;
            margin-top: 15px;
        }
    </style>
</head>

<body>

<div class="form-box">
    <h2>Add Book</h2>

   <form action="addBook" method="post">
    <input type="text" name="title" placeholder="Enter Title" required>
    <input type="text" name="author" placeholder="Enter Author" required>
    <input type="text" name="isbn" placeholder="Enter ISBN" required>
    <input type="number" name="copies" placeholder="Enter Number of Copies" required>

    <button type="submit">Add Book</button>
</form>

    <a href="admin.jsp">⬅ Back</a>
</div>

</body>
</html>