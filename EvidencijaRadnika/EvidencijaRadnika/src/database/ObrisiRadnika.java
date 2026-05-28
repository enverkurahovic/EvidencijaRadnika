package database;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class ObrisiRadnika {

    public static void main(String[] args) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM Radnik WHERE RadnikID = ?";

            PreparedStatement pst = con.prepareStatement(sql);

            pst.setInt(1, 1);

            pst.executeUpdate();

            System.out.println("Radnik obrisan!");

        } catch (Exception e) {

            System.out.println("Greska!");
            System.out.println(e);
        }
    }
}