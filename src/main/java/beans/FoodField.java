package beans;

import java.io.Serializable; 

public class FoodField implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private int fieldId;
	private String name;
	private String backImageUrl;
	
	
	public int getFieldId() {
		return fieldId;
	}
	public String getName() {
		return name;
	}
	public String getBackImageUrl() {
		return backImageUrl;
	}
	
	
	public void setFieldId(int fieldId) {
		this.fieldId = fieldId;
	}
	public void setName(String name) {
		this.name = name;
	}
	public void setBackImageUrl(String backImageUrl) {
		this.backImageUrl = backImageUrl;
	}
	

}
