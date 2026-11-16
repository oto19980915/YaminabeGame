
package service;

import java.util.ArrayList;

import beans.FoodCard;
import beans.SpellCard;
import model.Player;


public class EraseSpellcard {

    public void execute(Player p, int spellCardId) {

        // スペルIDが0の場合
        if (spellCardId == 0) {

            // 食材手札のVisibleをtrueに変更
            for (FoodCard food : p.getFoodHand()) {

                if (food != null && !food.isVisible()) {
                    food.setVisible(true);
                }
            }
        }

        // スペルカードの手札を取得
        ArrayList<SpellCard> spellHand = p.getSpellHand();

        // 使用したスペルカードをnullにする
        for (int i = 0; i < spellHand.size(); i++) {

            SpellCard card = spellHand.get(i);

            // スペルIDで判定する
            if (card != null
                    && card.getSpellId() == spellCardId) {

                spellHand.set(i, null);
                return;
            }
        }
    }
}
