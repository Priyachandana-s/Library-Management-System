package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.MemberDAO;

@WebServlet("/addMember")
public class AddMemberServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");

        int result = MemberDAO.addMember(name, email);

        if (result > 0) {
            response.sendRedirect("admin.jsp");
        } else {
            response.getWriter().println("Error adding member");
        }
    }
}