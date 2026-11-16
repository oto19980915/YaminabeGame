package service;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.Random;

import beans.FoodCard;
import model.Player;


public class GetFood {

    // 通常の食材取得
    public void execute(Player p, int foodFieldId) {

        ArrayList<FoodCard> targetField = null;

        // 選択されたフィールドを判定
        switch (foodFieldId) {
            case 1:
                targetField = p.getUmi();
                break;

            case 2:
                targetField = p.getTahata();
                break;

            case 3:
                targetField = p.getBokuzyou();
                break;

            case 4:
                targetField = p.getMise();
                break;

            default:
                return;
        }

        // フィールドに食材が存在しない場合
        if (targetField == null || targetField.isEmpty()) {
            return;
        }

        // ランダムに食材を1枚選択
        Random random = new Random();
        int index = random.nextInt(targetField.size());

        // FoodHandに追加
        FoodCard foodCard = targetField.remove(index);
        // 通常取得した食材は裏向きにする
        foodCard.setVisible(false);
        p.getFoodHand().add(foodCard);
    }


    // スペルカードによる指定食材の取得
    public void executeByFoodId(Player p, int foodId) {

        // 海フィールドを検索
        Iterator<FoodCard> umiIterator =
                p.getUmi().iterator();

        while (umiIterator.hasNext()) {
            FoodCard card = umiIterator.next();

            if (card.getFoodId() == foodId) {
            	card.setVisible(true); // 食材カードを表表示
                p.getFoodHand().add(card);
                umiIterator.remove();
                return;
            }
        }

        // 畑フィールドを検索
        Iterator<FoodCard> tahataIterator =
                p.getTahata().iterator();

        while (tahataIterator.hasNext()) {
            FoodCard card = tahataIterator.next();

            if (card.getFoodId() == foodId) {
            	card.setVisible(true); // 食材カードを表表示
                p.getFoodHand().add(card);
                tahataIterator.remove();
                return;
            }
        }

        // 牧場フィールドを検索
        Iterator<FoodCard> bokzyouIterator =
                p.getBokuzyou().iterator();

        while (bokzyouIterator.hasNext()) {
            FoodCard card = bokzyouIterator.next();

            if (card.getFoodId() == foodId) {
            	card.setVisible(true); // 食材カードを表表示
                p.getFoodHand().add(card);
                bokzyouIterator.remove();
                return;
            }
        }
        

        // 店フィールドを検索
        Iterator<FoodCard> miseIterator =
                p.getMise().iterator();

        while (miseIterator.hasNext()) {
            FoodCard card = miseIterator.next();

            if (card.getFoodId() == foodId) {
            	card.setVisible(true); // 食材カードを表表示
                p.getFoodHand().add(card);
                miseIterator.remove();
                return;
            }
        }

        // どのフィールドにも存在しなかった場合は何もしない
    }
}
