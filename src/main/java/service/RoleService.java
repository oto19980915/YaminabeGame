
package service;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import beans.FoodCard;
import beans.Role;

public class RoleService {

    // 取得した食材から成立する役をすべて探す
    public List<Role> findMatches(
            List<FoodCard> foodCards,
            List<Role> allRoles) {

        List<Role> matchedRoles = new ArrayList<>();

        // 取得した食材IDをまとめる
        Set<Integer> foodIds = new HashSet<>();

        for (FoodCard food : foodCards) {
            foodIds.add(food.getFoodId());
        }

        // 各役の成立条件を確認する
        for (Role role : allRoles) {
            int[] requiredIds = role.getRequiredIds();

            if (requiredIds == null || requiredIds.length == 0) {
                continue;
            }

            boolean matched = true;

            for (int requiredId : requiredIds) {
                if (!foodIds.contains(requiredId)) {
                    matched = false;
                    break;
                }
            }

            if (matched) {
                matchedRoles.add(role);
            }
        }

        return matchedRoles;
    }
}
