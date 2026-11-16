package beans;

import java.io.Serializable; 

public class FoodCard implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private int foodId;
	private String name;
	private String imageUrl;
	private int fieldId;
	private boolean visible;
	private String backImageUrl;
	
	public FoodCard() {}
	
	
	public FoodCard(int foodId2, String name2, int fieldId2, boolean b) {
		// TODO 自動生成されたコンストラクター・スタブ
		this.setFoodId(foodId2);
		this.setName(name2);
		this.setFieldId(fieldId2);
		this.setVisible(b);
	}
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
	public String getBackImageUrl() {
		return backImageUrl;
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
	public void setBackImageUrl(String backImageUrl) {
		this.backImageUrl = backImageUrl;
	}

}


