
package model;

import java.util.ArrayList;

import beans.FoodCard;
import beans.FoodField;
import beans.SpellCard;

public class Player {

    // フィールド
    private ArrayList<FoodField> foodFields;
    private ArrayList<FoodCard> Umi;
    private ArrayList<FoodCard> Tahata;
    private ArrayList<FoodCard> Bokuzyou;
    private ArrayList<FoodCard> Mise;
    private ArrayList<FoodCard> foodHand;
    private ArrayList<SpellCard> spellHand;
    private ArrayList<Round> roundResults;

    private int roundNo;
    private int targetScore;
    private int foodCount;
    private int selectedField;
    private boolean requestFood;
    private int resulttotal;
    private String resulttitle;

    // コンストラクタ
    public Player() {
        this.foodFields = new ArrayList<>();
        this.Umi = new ArrayList<>();
        this.Tahata = new ArrayList<>();
        this.Bokuzyou = new ArrayList<>();
        this.Mise = new ArrayList<>();
        this.foodHand = new ArrayList<>();
        this.spellHand = new ArrayList<>();
        this.roundResults = new ArrayList<>();

        this.roundNo = 0;
        this.foodCount = 0;
        this.selectedField = 0;
        this.requestFood = false;
        this.resulttotal = 0;
        this.resulttitle = "";
    }

    // 食材フィールド
    public ArrayList<FoodField> getFoodFields() {
        return foodFields;
    }

    public void setFoodFields(ArrayList<FoodField> foodFields) {
        this.foodFields = foodFields;
    }

    // フィールド上の食材カード
    public ArrayList<FoodCard> getUmi() {
        return Umi;
    }

    public void setUmi(ArrayList<FoodCard> Umi) {
        this.Umi = Umi;
    }

    public ArrayList<FoodCard> getTahata() {
        return Tahata;
    }

    public void setTahata(ArrayList<FoodCard> Tahata) {
        this.Tahata = Tahata;
    }
    
    public ArrayList<FoodCard> getBokuzyou() {
        return Bokuzyou;
    }

    public void setBokuzyou(ArrayList<FoodCard> Bokuzyou) {
        this.Bokuzyou = Bokuzyou;
    }
    
    public ArrayList<FoodCard> getMise() {
        return Mise;
    }

    public void setMise(ArrayList<FoodCard> Mise) {
        this.Mise = Mise;
    }

    // 手札の食材カード
    public ArrayList<FoodCard> getFoodHand() {
        return foodHand;
    }

    public void setFoodHand(ArrayList<FoodCard> foodHand) {
        this.foodHand = foodHand;
    }

    // 手札のスペルカード
    public ArrayList<SpellCard> getSpellHand() {
        return spellHand;
    }

    public void setSpellHand(ArrayList<SpellCard> spellHand) {
        this.spellHand = spellHand;
    }

    // ラウンド結果
    public ArrayList<Round> getRoundResults() {
        return roundResults;
    }

    public void setRoundResults(ArrayList<Round> roundResults) {
        this.roundResults = roundResults;
    }

    // ラウンド番号
    public int getRoundNo() {
        return roundNo;
    }

    public void setRoundNo(int roundNo) {
        this.roundNo = roundNo;
    }
    
    // ラウンドの目標点数
    public int getTargetScore() {
        return targetScore;
    }
 
    public void setTargetScore(int targetScore) {
        this.targetScore = targetScore;
    }

    // 食材数
    public int getFoodCount() {
        return foodCount;
    }

    public void setFoodCount(int foodCount) {
        this.foodCount = foodCount;
    }

    // 選択したフィールド
    public int getSelectedField() {
        return selectedField;
    }

    public void setSelectedField(int selectedField) {
        this.selectedField = selectedField;
    }

    // 食材要求フラグ
    public boolean getRequestFood() {
        return requestFood;
    }

    public void setRequestFood(boolean requestFood) {
        this.requestFood = requestFood;
    }

    // 合計結果
    public int getResulttotal() {
        return resulttotal;
    }

    public void setResulttotal(int resulttotal) {
        this.resulttotal = resulttotal;
    }

    // 結果タイトル
    public String getResulttitle() {
        return resulttitle;
    }

    public void setResulttitle(String resulttitle) {
        this.resulttitle = resulttitle;
    }
}
