package beans;
import java.io.Serializable;
import java.time.LocalDateTime; 

public class Score implements Serializable { 

    private static final long serialVersionUID = 1L; 


	private String gameId;
	private int totalScore;
	private int titleId;
	private LocalDateTime createdAt;
	
	
	public String getGameId() {
		return gameId;
	}
	public int getTotalScore() {
		return totalScore;
	}
	public int getTitleId() {
		return titleId;
	}
	public LocalDateTime getCreatedAt() {
		return createdAt;
	}
	
	
	public void setGameId(String gameId) {
		this.gameId = gameId;
	}
	public void setTotalScore(int totalScore) {
		this.totalScore = totalScore;
	}
	public void setTitleId(int titleId) {
		this.titleId = titleId;
	}
	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}
	

}
