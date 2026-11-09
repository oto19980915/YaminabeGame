package model;

public class RoundCount {
	
	public void next(Player p) {
	    int roundNo=p.getRoundNo();
	    
	    roundNo++;
	    
	    p.setRoundNo(roundNo);
	}

}
