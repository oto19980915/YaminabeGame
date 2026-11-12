package model;

public class TargetScore {

    // ラウンドごとの目標点
    private static final int[] TARGET_SCORES = {20, 30, 40};

    public int getTarget(Player p) {

        int roundNo = p.getRoundNo();

        if (roundNo < 1 || roundNo > TARGET_SCORES.length) {
            throw new IllegalArgumentException(
                "不正なラウンド数です: " + roundNo
            );
        }

        return TARGET_SCORES[roundNo - 1];
    }
}
