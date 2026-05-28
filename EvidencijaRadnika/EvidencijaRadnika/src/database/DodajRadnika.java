package database;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DodajRadnika {

    public static void main(String[] args) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO Radnik(Ime, Prezime, DatumRodjenja, DatumZaposlenja, KvalifikacijaID, Telefon) VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement pst = con.prepareStatement(sql);

            pst.setString(1, "Marko");
            pst.setString(2, "Markovic");
            pst.setString(3, "1995-05-10");
            pst.setString(4, "2024-01-15");
            pst.setInt(5, 1);
            pst.setString(6, "061123456");

            pst.executeUpdate();

            System.out.println("Radnik dodat!");

        } catch (Exception e) {

            System.out.println(e);

        }

    }
}