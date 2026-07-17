<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <!-- IMPORTANT: Correct CSS path -->
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>

<body>

    <!-- HEADER -->
    <div class="header">
        📚 Library Management System - Admin Panel
    </div>

    <!-- MAIN CARDS -->
    <div class="container">
    
   

        <a href="addBook.jsp">
            <div class="card">
                <div class="icon">📚</div>
                <div>Add Book</div>
            </div>
        </a>

        <a href="viewBooks">
            <div class="card">
                <div class="icon">📖</div>
                <div>View Books</div>
            </div>
        </a>

        <a href="addMember.jsp">
            <div class="card">
                <div class="icon">🧑‍💼</div>
                <div>Add Member</div>
            </div>
        </a>

        <a href="issueBook.jsp">
            <div class="card">
                <div class="icon">📦</div>
                <div>Issue Book</div>
            </div>
        </a>

        <a href="returnBook.jsp">
            <div class="card">
                <div class="icon">🔄</div>
                <div>Return Book</div>
            </div>
        </a>
        
         <a href="overdue.jsp">
   			<div class="card">
        	<div class="icon">⚠️</div>
       		 <div>Overdue Books</div>
    </div>
		</a>

    </div>

</body>
</html>