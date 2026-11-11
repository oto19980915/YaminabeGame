package model;

import java.util.ArrayList;

import beans.FoodCard;
import beans.Role;

public class Round {

    // フィールド
    private int number;
    private int target;
    private int score;
    private boolean passed;
    private ArrayList<FoodCard> foodHand;
    private ArrayList<Role> roles;

    // コンストラクタ
    public Round() {
        this.foodHand = new ArrayList<>();
        this.roles = new ArrayList<>();
    }

    // ラウンド番号
    public int getNumber() {
        return number;
    }

    public void setNumber(int number) {
        this.number = number;
    }

    // 目標点
    public int getTarget() {
        return target;
    }

    public void setTarget(int target) {
        this.target = target;
    }

    // 獲得点
    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }

    // 達成判定
    public boolean isPassed() {
        return passed;
    }

    public void setPassed(boolean passed) {
        this.passed = passed;
    }

    // 食材手札
    public ArrayList<FoodCard> getFoodHand() {
        return foodHand;
    }

    public void setFoodHand(ArrayList<FoodCard> foodHand) {
        this.foodHand = foodHand;
    }

    // 成立役
    public ArrayList<Role> getRoles() {
        return roles;
    }

    public void setRoles(ArrayList<Role> roles) {
        this.roles = roles;
    }
}