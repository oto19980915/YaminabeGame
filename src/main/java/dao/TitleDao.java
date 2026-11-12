package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import beans.Title;

public class TitleDao {

	public Title[] findAll() throws SQLException{
		String sql = "SELECT title_id, name,minimum_score "
				+ "FROM `title` ORDER BY title_id";
		
		List<Title> titles = new ArrayList<>();
		
		try (Connection connection = Database.getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			ResultSet resultSet = statement.executeQuery()){
			
			while (resultSet.next()) {
				Title title = new Title();
				title.setTitleId(resultSet.getInt("title_id"));
				title.setName(resultSet.getString("name"));
				title.setMinimumScore(resultSet.getInt("minimum_score"));
				titles.add(title);
				
			}
			
		}
		
		return titles.toArray(new Title[0]);
	}

}

