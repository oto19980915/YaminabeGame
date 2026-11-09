package beans;

import java.io.Serializable; 

public class Role implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private int roleId;
	private String name;
	private int[] requiredIds;
	private int score;
	
	
	public int getRoleId() {
		return roleId;
	}
	public String getName() {
		return name;
	}
	public int[] getRequiredIds() {
		return requiredIds;
	}
	public int getScore() {
		return score;
	}
	
	
	public void setRoleId(int roleId) {
		this.roleId = roleId;
	}
	public void setName(String name) {
		this.name = name;
	}
	public void setRequiredIds(int[] requiredIds) {
		this.requiredIds = requiredIds;
	}
	public void setScore(int score) {
		this.score = score;
	}
	
	
	

}
