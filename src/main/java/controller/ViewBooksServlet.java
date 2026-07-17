package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.BookDAO;
import model.Book;

@WebServlet("/viewBooks")
public class ViewBooksServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Book> list = BookDAO.getAllBooks();

        request.setAttribute("bookList", list);

        request.getRequestDispatcher("viewBooks.jsp").forward(request, response);
    }
}