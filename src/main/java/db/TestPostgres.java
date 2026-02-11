package db;

import java.sql.Connection;

public class TestPostgres {

    public static void main(String[] args) {
        Connection conn = DBUtil.getConnection();

        if (conn != null) {
            System.out.println("PostgreSQL connected successfully!");
        } else {
            System.out.println("Connection failed.");
        }
    }
}
