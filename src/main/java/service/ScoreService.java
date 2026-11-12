
package service;

import java.util.List;

import beans.Role;

public class ScoreService {

    // 成立した役の得点を合計する
    public int calculate(List<Role> roles) {
        int total = 0;

        for (Role role : roles) {
            total += role.getScore();
        }

        return total;
    }

    // ラウンドの目標点を達成したか判定する
    public boolean achieved(int score, int target) {
        return score >= target;
    }
}
