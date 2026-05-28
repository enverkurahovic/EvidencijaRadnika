package database;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/evidencija_radnika",
                    "root",
                    ""
            );

            System.out.println("Uspesna konekcija!");

            return conn;

        } catch (Exception e) {

            System.out.println("Greska:");
            System.out.println(e);

            return null;
        }
    }
    public static void main(String[] args) {

    getConnection();

}
}