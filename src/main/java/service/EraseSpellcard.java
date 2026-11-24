package service;

import java.util.ArrayList;

import beans.FoodCard;
import beans.SpellCard;
import model.Player;

public class EraseSpellcard {

    public boolean execute(Player p, int spellCardId) {

        // スペルカードの手札を取得
        ArrayList<SpellCard> spellHand = p.getSpellHand();

        for (int i = 0; i < spellHand.size(); i++) {

            SpellCard card = spellHand.get(i);

            // スペルIDで判定する
            if (card != null
                    && card.getSpellId() == spellCardId) {

                // スペルIDが0の場合
                if (spellCardId == 0) {

                    boolean hasHiddenCard = false;

                    // 食材手札のVisibleをtrueに変更
                    for (FoodCard food : p.getFoodHand()) {

                        if (food != null && !food.isVisible()) {
                            food.setVisible(true);
                            hasHiddenCard = true;
                        }
                    }

                    // 裏向きの食材カードがなければ使用不可
                    if (!hasHiddenCard) {
                        return false;
                    }
                }

                // 使用したスペルカードをnullにする
                spellHand.set(i, null);
                return true;
            }
        }

        // 該当するスペルカードが存在しない場合
        return false;
    }
}

