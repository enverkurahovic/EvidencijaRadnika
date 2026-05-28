package database;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class IzmeniRadnika {

    public static void main(String[] args) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE Radnik SET Telefon = ? WHERE RadnikID = ?";

            PreparedStatement pst = con.prepareStatement(sql);

            pst.setString(1, "062999888");
            pst.setInt(2, 1);

            pst.executeUpdate();

            System.out.println("Radnik izmenjen!");

        } catch (Exception e) {

            System.out.println("Greska!");
            System.out.println(e);
        }
    }
}