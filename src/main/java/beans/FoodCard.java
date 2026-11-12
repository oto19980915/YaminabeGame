package beans;

import java.io.Serializable; 

public class FoodCard implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private int foodId;
	private String name;
	private String imageUrl;
	private int fieldId;
	private boolean visible;
	
	
	public int getFoodId() {
		return foodId;
	}
	public String getName() {
		return name;
	}
	public String getImageUrl() {
		return imageUrl;
	}
	public int getFieldId() {
		return fieldId;
	}
	public boolean isVisible() {
		return visible;
	}
	
	
	public void setFoodId(int foodId) {
		this.foodId = foodId;
	}
	public void setName(String name) {
		this.name = name;
	}
	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}
	public void setFieldId(int fieldId) {
		this.fieldId = fieldId;
	}
	public void setVisible(boolean visible) {
		this.visible = visible;
	}

}


