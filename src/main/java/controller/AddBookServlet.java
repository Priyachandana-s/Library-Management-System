package controller;

import java.sql.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnection;

@WebServlet("/addBook")
public class AddBookServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String title = request.getParameter("title");
	    String author = request.getParameter("author");
	    String isbn = request.getParameter("isbn");
	    int copies = Integer.parseInt(request.getParameter("copies"));
	    

	    

	    // ADD THIS HERE
	    if (copies <= 0) {
	        out.println("<script>");
	        out.println("alert('Number of copies must be greater than 0');");
	        out.println("window.location='addBook.jsp';");
	        out.println("</script>");
	        return;
	    }

	    try (Connection con = DBConnection.getConnection()) {

	        // 1) check if ISBN already exists
	        PreparedStatement check = con.prepareStatement(
	            "SELECT id FROM books WHERE isbn=?"
	        );
	        check.setString(1, isbn);
	        ResultSet rs = check.executeQuery();

	        if (rs.next()) {
	            // 2) if exists → increase counts (do not insert new row)
	            PreparedStatement update = con.prepareStatement(
	                "UPDATE books SET total_copies = total_copies + ?, " +
	                "available_copies = available_copies + ? WHERE isbn=?"
	            );
	            update.setInt(1, copies);
	            update.setInt(2, copies);
	            update.setString(3, isbn);
	            update.executeUpdate();

	        } else {
	            // 3) if not exists → insert new book
	            PreparedStatement insert = con.prepareStatement(
	                "INSERT INTO books(title, author, isbn, total_copies, available_copies) VALUES (?, ?, ?, ?, ?)"
	            );
	            insert.setString(1, title);
	            insert.setString(2, author);
	            insert.setString(3, isbn);
	            insert.setInt(4, copies);
	            insert.setInt(5, copies);
	            insert.executeUpdate();
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    response.sendRedirect("addBook.jsp");
	}
   
}