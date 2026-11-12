package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import beans.SpellCard;


public class SpellCardDao {
	
	public SpellCard[] findAll() throws SQLException{
		String sql = "SELECT spell_id,name,description "
				+ "FROM spell_card ORDER BY spell_id";
		List<SpellCard> spellCards = new ArrayList<>();
		
		try (Connection connection = Database.getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			ResultSet resultSet = statement.executeQuery()){
			
			while (resultSet.next()) {
				SpellCard spell = new SpellCard();
				spell.setSpellId(resultSet.getInt("spell_id"));
				spell.setName(resultSet.getString("name"));
				spell.setDescription(resultSet.getString("description"));
				spellCards.add(spell);
				
			}
		}
		return spellCards.toArray(new SpellCard[0]);
	}

}


