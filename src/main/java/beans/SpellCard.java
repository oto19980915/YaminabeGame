package beans;

import java.io.Serializable; 

public class SpellCard implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private int spellId;
	private String name;
	private String description;
	private int foodId;
	
	
	public int getSpellId() {
		return spellId;
	}
	public String getName() {
		return name;
	}
	public String getDescription() {
		return description;
	}
	public int getFoodId() {
		return foodId;
	}
	
	
	public void setSpellId(int spellId) {
		this.spellId = spellId;
	}
	public void setName(String name) {
		this.name = name;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public void setFoodId(int foodId) {
		this.foodId = foodId;
	}
	
	
	

}
