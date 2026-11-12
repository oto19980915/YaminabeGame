package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import beans.FoodCard;


public class FoodCardDao {
	
	public FoodCard[] findAll() throws SQLException{
		String sql = "SELECT food_id,name,field_id,image_url " 
				+ "FROM food_card ORDER BY food_id";
		List<FoodCard> foods = new ArrayList<>();
		
		try (Connection connection = Database.getConnection();
			PreparedStatement statement	= connection.prepareStatement(sql);
			ResultSet resultSet = statement.executeQuery()){
			
			while (resultSet.next()) {
				FoodCard food = new FoodCard();
				food.setFoodId(resultSet.getInt("food_id"));
				food.setName(resultSet.getString("name"));
				food.setFieldId(resultSet.getInt("field_id"));
				food.setImageUrl(resultSet.getString("image_url"));
				foods.add(food);
			}
		}
		
		return foods.toArray(new FoodCard[0]);
		
		
		
	}

}

