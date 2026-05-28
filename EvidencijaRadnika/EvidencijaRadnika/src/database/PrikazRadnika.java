package database;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class PrikazRadnika {

    public static void main(String[] args) {

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT * FROM Radnik");

            while (rs.next()) {

                System.out.println("ID: " + rs.getInt("RadnikID"));
                System.out.println("Ime: " + rs.getString("Ime"));
                System.out.println("Prezime: " + rs.getString("Prezime"));
                System.out.println("Datum rodjenja: " + rs.getString("DatumRodjenja"));
                System.out.println("Datum zaposlenja: " + rs.getString("DatumZaposlenja"));
                System.out.println("Telefon: " + rs.getString("Telefon"));

                System.out.println("-------------------");
            }

        } catch (Exception e) {

            System.out.println("Greska!");
            System.out.println(e);
        }
    }
}