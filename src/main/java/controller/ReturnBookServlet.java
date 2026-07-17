package controller;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnection;

@WebServlet("/returnBook")
public class ReturnBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookId = Integer.parseInt(request.getParameter("bookId"));
        int memberId = Integer.parseInt(request.getParameter("memberId"));

        try {
            Connection con = DBConnection.getConnection();

            // get active transaction
            PreparedStatement ps = con.prepareStatement(
                "SELECT issue_date FROM transactions WHERE book_id=? AND member_id=? AND return_date IS NULL"
            );

            ps.setInt(1, bookId);
            ps.setInt(2, memberId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                LocalDate issueDate = rs.getDate("issue_date").toLocalDate();
                LocalDate returnDate = LocalDate.now();

                long days = ChronoUnit.DAYS.between(issueDate, returnDate);

                int fine = 0;
                if (days > 7) {
                    fine = (int) ((days - 7) * 10);
                }

                System.out.println("Fine: " + fine);

                // update transaction
                PreparedStatement update = con.prepareStatement(
                    "UPDATE transactions SET return_date=? WHERE book_id=? AND member_id=? AND return_date IS NULL"
                );

                update.setDate(1, java.sql.Date.valueOf(returnDate));
                update.setInt(2, bookId);
                update.setInt(3, memberId);

                update.executeUpdate();

                // increase available copies
                PreparedStatement updateBook = con.prepareStatement(
                    "UPDATE books SET available_copies = available_copies + 1 WHERE id=?"
                );

                updateBook.setInt(1, bookId);
                updateBook.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("admin.jsp");
    }
}