package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import util.DBConnection;

public class MemberDAO {

    public static int addMember(String name, String email) {

        int status = 0;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO members(name, email) VALUES (?, ?)"
            );

            ps.setString(1, name);
            ps.setString(2, email);

            status = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}