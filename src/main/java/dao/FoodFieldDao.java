package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import beans.FoodField;

public class FoodFieldDao {

    public FoodField[] findAll() throws SQLException {
        String sql = "SELECT field_id, name,back_image_url FROM food_field ORDER BY field_id";
        List<FoodField> fields = new ArrayList<>();

        try (Connection connection = Database.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                FoodField field = new FoodField();
                field.setFieldId(resultSet.getInt("field_id"));
                field.setName(resultSet.getString("name"));
                field.setBackImageUrl(resultSet.getString("back_image_url"));
                fields.add(field);
            }
        }

        return fields.toArray(new FoodField[0]);
    }
}
