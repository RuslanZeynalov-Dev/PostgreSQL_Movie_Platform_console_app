package ru.ze.attempt.models.concretes;

import ru.ze.attempt.models.abstracts.SQLRunnable;

import java.sql.*;

public class Platform {
    Connection connection;
    Statement statement;

    public static void doSafe(SQLRunnable runnable){
        try{
            runnable.run();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public Platform(String url,String user,String password){
        doSafe( ()-> setConnection(url, user, password) );
    }

    public void setConnection(String url,String user,String password) throws SQLException {
        connection = DriverManager.getConnection(url, user, password);
        statement=connection.createStatement();
        System.out.println("Bağlantı başarılı!");
    }

    public void printTable(ResultSet rs,String... columns) throws SQLException {
        while (rs.next()) {
            System.out.print(" | ");
            for(String column:columns){
                System.out.print(rs.getString(column) + " | ");
            }
            System.out.println();
        }
    }

    public void showAll() throws SQLException {
        ResultSet rs = statement.executeQuery(
                "SELECT * FROM Tablo");
        printTable(rs, "name", "year", "cast", "directors", "genres");
    }

    public void filter(String category,String year) throws SQLException{
        String sql="SELECT * FROM Tablo " +
                "Where genres ILIKE '%"+category+"%' ";
        if (!year.isEmpty())
            sql+="AND year="+Integer.valueOf(year);
        ResultSet rs = statement.executeQuery(sql);
        printTable(rs, "name", "year", "cast", "directors", "genres");
    }
    public void search(String name) throws  SQLException{
        ResultSet rs= statement.executeQuery("Select * from Tablo "+
                                                  "Where name ILIKE '%"+name+"%'");
        printTable(rs, "name", "year", "cast", "directors", "genres");
    }

}
