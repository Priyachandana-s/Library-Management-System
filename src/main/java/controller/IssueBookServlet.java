package controller;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnection;

@WebServlet("/issueBook")
public class IssueBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookId = Integer.parseInt(request.getParameter("bookId"));
        int memberId = Integer.parseInt(request.getParameter("memberId"));

        try {
            Connection con = DBConnection.getConnection();

            // check available copies
            PreparedStatement check = con.prepareStatement(
                "SELECT available_copies FROM books WHERE id=?"
            );
            check.setInt(1, bookId);
            ResultSet rs = check.executeQuery();

            if (rs.next() && rs.getInt("available_copies") > 0) {

                // insert transaction
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO transactions(book_id, member_id, issue_date, status) VALUES (?, ?, ?, ?)"
                );

                ps.setInt(1, bookId);
                ps.setInt(2, memberId);
                ps.setDate(3, java.sql.Date.valueOf(LocalDate.now()));
                ps.setString(4, "issued");

                ps.executeUpdate();

                // decrease available copies
                PreparedStatement update = con.prepareStatement(
                    "UPDATE books SET available_copies = available_copies - 1 WHERE id=?"
                );
                update.setInt(1, bookId);
                update.executeUpdate();

            } else {
                System.out.println("No copies available");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("admin.jsp");
    }
}