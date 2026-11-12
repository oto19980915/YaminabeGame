package dao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class Database {

    public static Connection getConnection() throws SQLException {
        Properties properties = new Properties();

        // 接続先とMySQLユーザー名を設定ファイルから読む
        try (InputStream input = Database.class
                .getResourceAsStream("/database.properties")) {

            if (input == null) {
                throw new SQLException("database.properties が見つかりません");
            }

            properties.load(input);
        } catch (IOException e) {
            throw new SQLException(e);
        }

        // パスワードをTomcatの起動設定から読む
        String password = System.getenv("DB_PASSWORD");

        if (password == null) {
            throw new SQLException("環境変数 DB_PASSWORD が未設定です");
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(e);
        }

        return DriverManager.getConnection(
                properties.getProperty("db.url"),
                properties.getProperty("db.user"),
                password);
    }
}
