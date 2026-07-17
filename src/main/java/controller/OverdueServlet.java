package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnection;

@WebServlet("/overdue")
public class OverdueServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                "SELECT b.title, m.name, t.issue_date " +
                "FROM transactions t " +
                "JOIN books b ON t.book_id = b.id " +
                "JOIN members m ON t.member_id = m.id " +
                "WHERE t.status = 'issued' " +
                "AND DATEDIFF(CURDATE(), t.issue_date) > 7"
            );

            out.println("<h2>Overdue Books</h2>");
            out.println("<table border='1'>");
            out.println("<tr><th>Book</th><th>Member</th><th>Issue Date</th></tr>");

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getString("title") + "</td>");
                out.println("<td>" + rs.getString("name") + "</td>");
                out.println("<td>" + rs.getDate("issue_date") + "</td>");
                out.println("</tr>");
            }

            out.println("</table>");
            out.println("<br><a href='admin.jsp'>Back</a>");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}