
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
        this.number = 0;
        this.target = 0;
        this.score = 0;
        this.passed = false;
        this.foodHand = new ArrayList<>();
        this.roles = new ArrayList<>();
    }

    // Getter・Setter
    public int getNumber() {
        return number;
    }

    public void setNumber(int number) {
        this.number = number;
    }

    public int getTarget() {
        return target;
    }

    public void setTarget(int target) {
        this.target = target;
    }

    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }

    public boolean isPassed() {
        return passed;
    }

    public void setPassed(boolean passed) {
        this.passed = passed;
    }

    public ArrayList<FoodCard> getFoodHand() {
        return foodHand;
    }

    public void setFoodHand(ArrayList<FoodCard> foodHand) {
        this.foodHand = foodHand;
    }

    public ArrayList<Role> getRoles() {
        return roles;
    }

    public void setRoles(ArrayList<Role> roles) {
        this.roles = roles;
    }
}
