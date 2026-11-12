package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import beans.Score;

public class ScoreDao {
	
	public Score[] findAll() throws SQLException{
		String sql = "SELECT game_id,total_score,title_id,created_at "
				+ "FROM score ORDER BY game_id";
		List<Score> scores = new ArrayList<>();
		
		try (Connection connection = Database.getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			ResultSet resultSet = statement.executeQuery()){
			
			while (resultSet.next()) {
				Score score = new Score();
				score.setGameId(resultSet.getString("game_id"));
				score.setTotalScore(resultSet.getInt("total_score"));
				score.setTitleId(resultSet.getInt("title_id"));
				score.setCreatedAt(resultSet.getTimestamp("created_at").toLocalDateTime());
				scores.add(score);
			}
		}
		return scores.toArray(new Score[0]);
	}

}

