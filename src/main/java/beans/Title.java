package beans;

import java.io.Serializable; 

public class Title implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private int titleId;
	private String name;
	private int minimumScore;
	
	
	public int getTitleId() {
		return titleId;
	}
	public String getName() {
		return name;
	}
	public int getMinimumScore() {
		return minimumScore;
	}
	
	
	public void setTitleId(int titleId) {
		this.titleId = titleId;
	}
	public void setName(String name) {
		this.name = name;
	}
	public void setMinimumScore(int minimumScore) {
		this.minimumScore = minimumScore;
	}
	

}
