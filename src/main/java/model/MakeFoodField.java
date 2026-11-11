
package model;

import java.util.ArrayList;
import java.util.Comparator;

import beans.FoodCard;
import beans.FoodField;
import dao.FoodCardDao;
import dao.FoodFieldDao;

public class MakeFoodField {

    public void execute(Player player) throws Exception {

        // ① 食材フィールド情報を取得
        FoodFieldDao foodFieldDao = new FoodFieldDao();

        ArrayList<FoodField> foodFields =
                foodFieldDao.findAll();

        // ID順に並べる
        foodFields.sort(
                Comparator.comparingInt(FoodField::getID)
        );

        // ② 食材カード情報を取得
        FoodCardDao foodCardDao = new FoodCardDao();

        ArrayList<FoodCard> foodCards =
                foodCardDao.findAll();

        // ③ ラウンド用の新しいリストを作成
        ArrayList<FoodCard> Umi = new ArrayList<>();
        ArrayList<FoodCard> Tahata = new ArrayList<>();
        ArrayList<FoodCard> Bokuzyou = new ArrayList<>();
        ArrayList<FoodCard> Mise = new ArrayList<>();

        // ④ 食材カードを3枚ずつ生成
        for (FoodCard card : foodCards) {

            for (int i = 0; i < 3; i++) {

                FoodCard newCard = new FoodCard(
                        card.getID(),
                        card.getName(),
                        card.getFieldId(),
                        false
                );

                // fieldIdによって振り分け
                switch (newCard.getFieldId()) {

                    case 1:
                        Umi.add(newCard);
                        break;

                    case 2:
                        Tahata.add(newCard);
                        break;

                    case 3:
                        Bokuzyou.add(newCard);
                        break;

                    case 4:
                        Mise.add(newCard);
                        break;

                    default:
                        throw new IllegalArgumentException(
                                "不正なfieldId: "
                                + newCard.getFieldId()
                        );
                }
            }
        }

        // ⑤ 全データの準備が完了したらPlayerを更新
        player.setFoodFields(foodFields);
        player.setUmi(Umi);
        player.setTahata(Tahata);
        player.setBokuzyou(Bokuzyou);
        player.setMise(Mise);
    }
}

