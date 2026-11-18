

package model;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Random;

import beans.FoodCard;
import beans.SpellCard;
import dao.SpellCardDao;

public class TehudaSetup {

    // ゲーム開始時・毎ラウンド開始時の手札初期化
    public void startGame(Player p) {

        // スペル手札を空にする
        p.setSpellHand(new ArrayList<SpellCard>());

        // 食材手札を空にする
        p.setFoodHand(new ArrayList<FoodCard>());
    }

    // ラウンド開始時の処理
    public void startRound(Player p, SpellCard spell)
            throws Exception {

        // ① ラウンド数を更新
        RoundCount roundCount = new RoundCount();
        roundCount.next(p);

        // ② 新しいRoundオブジェクトを作成
        Round round = new Round();

        // 現在のラウンド番号を設定
        round.setNumber(p.getRoundNo());

        // ③ ラウンドに対応する目標点を取得
        TargetScore targetScore = new TargetScore();
        int target = targetScore.getTarget(p);

        // Roundに目標点を設定（戦績計算用）
        round.setTarget(target);
         
        // Playerにも目標点を設定（セッションスコープ用）
        p.setTargetScore(target);

        // ④ RoundをPlayerのroundResultsに追加
        if (p.getRoundResults() == null) {
            p.setRoundResults(new ArrayList<Round>());
        }

        p.getRoundResults().add(round);


     // ⑤ DBからスペルカード情報を取得
        
        SpellCardDao SpellCardDao=new SpellCardDao();
        SpellCard[] spellCardArray = SpellCardDao.findAll();

        List<SpellCard> spellCards =
                new ArrayList<>(Arrays.asList(spellCardArray));


     // ⑥ 毎ラウンド手札を初期化
     startGame(p);

     // 新しいスペル手札を作成
     ArrayList<SpellCard> spellHand =
             new ArrayList<>();

     // スペルカード2種類を1枚ずつ格納
     for (SpellCard card : spellCards) {
         spellHand.add(card);
     }

     // ⑦ 要素番号1のスペルカードにランダムなfoodIdを設定
     if (spellHand.size() > 1) {

         Random random = new Random();

         // 1～20のランダムな整数を生成
         int randomFoodId = random.nextInt(20) + 1;

         // 要素番号1のスペルカードを取得
         SpellCard selectedSpell = spellHand.get(1);

         // foodIdにランダムな整数を設定
         selectedSpell.setFoodId(randomFoodId);
     }

     // ⑧ Playerにスペル手札を設定
     p.setSpellHand(spellHand);
  
        

        // ⑦ 食材カードをランダムに1枚取得

        // 4つの食材フィールドをまとめる
        List<ArrayList<FoodCard>> fields =
                new ArrayList<>();

        fields.add(p.getUmi());
        fields.add(p.getTahata());
        fields.add(p.getBokuzyou());
        fields.add(p.getMise());

        // 空でないフィールドを抽出
        List<ArrayList<FoodCard>> availableFields =
                new ArrayList<>();

        for (ArrayList<FoodCard> field : fields) {
            if (field != null && !field.isEmpty()) {
                availableFields.add(field);
            }
        }

        // 取得可能なカードがない場合
        if (availableFields.isEmpty()) {
            throw new IllegalStateException(
                "取得可能な食材カードがありません"
            );
        }
        
        

        Random random = new Random();

        // フィールドをランダムに選択
        int fieldIndex =
                random.nextInt(availableFields.size());

        ArrayList<FoodCard> selectedField =
                availableFields.get(fieldIndex);

        // 選択したフィールドからカードを1枚選択
        int cardIndex =
                random.nextInt(selectedField.size());

        FoodCard selectedCard =
                selectedField.get(cardIndex);

        // カードを表向きにする
        selectedCard.setVisible(true);

        // 食材手札に追加
        p.getFoodHand().add(selectedCard);

        // 元のフィールドからカードを削除
        selectedField.remove(cardIndex);

        // ⑧ スペル手札をPlayerに設定
        p.setSpellHand(spellHand);
    }
}
