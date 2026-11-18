
package model;

import java.util.ArrayList;
import java.util.Arrays;

import beans.FoodCard;
import beans.FoodField;
import dao.FoodCardDao;
import dao.FoodFieldDao;

public class MakeFoodField {

    public void execute(Player player) throws Exception {


    	// ① 食材フィールド情報を取得
    	FoodFieldDao foodFieldDao = new FoodFieldDao();

    	// 配列で取得
    	FoodField[] foodFieldArray = foodFieldDao.findAll();

    	// 配列をArrayListに変換
    	ArrayList<FoodField> foodFields =
    	        new ArrayList<>(Arrays.asList(foodFieldArray));



    	// ② 食材カード情報を取得
    	FoodCardDao foodCardDao = new FoodCardDao();

    	// 配列で取得
    	FoodCard[] foodCardArray = foodCardDao.findAll();

    	// 配列をArrayListに変換
    	ArrayList<FoodCard> foodCards =
    	        new ArrayList<>(Arrays.asList(foodCardArray));


        // ③ ラウンド用の新しいリストを作成
        ArrayList<FoodCard> Umi = new ArrayList<>();
        ArrayList<FoodCard> Tahata = new ArrayList<>();
        ArrayList<FoodCard> Bokuzyou = new ArrayList<>();
        ArrayList<FoodCard> Mise = new ArrayList<>();

        // ④ 食材カードを3枚ずつ生成
        for (FoodCard card : foodCards) {

            for (int i = 0; i < 3; i++) {

                FoodCard newCard = new FoodCard(
                        card.getFoodId(),
                        card.getName(),
                        card.getFieldId(),
                        false
                );

                // DBから取得した画像パスを引き継ぐ
                newCard.setImageUrl(card.getImageUrl());
                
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

