package dao;

import java.sql.*;
import java.util.*;

import model.Book;
import util.DBConnection;

public class BookDAO {

    public static int addBook(String title, String author) {
        int status = 0;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO books(title, author) VALUES (?, ?)"
            );

            ps.setString(1, title);
            ps.setString(2, author);

            status = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // 🔥 VERY IMPORTANT METHOD
    public static List<Book> getAllBooks() {

        List<Book> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement("SELECT * FROM books");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Book b = new Book();
                b.setId(rs.getInt("id"));
                b.setTitle(rs.getString("title"));
                b.setAuthor(rs.getString("author"));

                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}