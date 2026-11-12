
package service;

import java.util.List;

import beans.Title;
import model.Round;

public class TitleService {

    // 終了したラウンドの得点を合計する
    public int calculate(List<Round> rounds) {
        int total = 0;

        for (Round round : rounds) {
            total += round.getScore();
        }

        return total;
    }

    // 累積得点に応じた称号を決定する
    public Title achieved(int totalScore, List<Title> titles) {
        Title result = null;

        for (Title title : titles) {
            if (totalScore >= title.getMinimumScore()) {
                if (result == null ||
                    title.getMinimumScore() > result.getMinimumScore()) {
                    result = title;
                }
            }
        }

        return result;
    }
}
