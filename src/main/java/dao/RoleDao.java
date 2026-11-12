package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import beans.Role;

public class RoleDao {

    public Role[] findAll() throws SQLException {
        String sql = "SELECT role_id, name, required_ids, score "
                + "FROM `role` ORDER BY role_id";

        List<Role> roles = new ArrayList<>();

        try (Connection connection = Database.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                Role role = new Role();
                role.setRoleId(resultSet.getInt("role_id"));
                role.setName(resultSet.getString("name"));
                role.setScore(resultSet.getInt("score"));

                // DBの "13,5" を、Javaの int[] {13, 5} に変換する
                String[] parts = resultSet.getString("required_ids").split(",", -1);
                int[] requiredIds = new int[parts.length];

                for (int i = 0; i < parts.length; i++) {
                    requiredIds[i] = Integer.parseInt(parts[i].trim());
                }

                role.setRequiredIds(requiredIds);
                roles.add(role);
            }
        }

        return roles.toArray(new Role[0]);
    }
}
