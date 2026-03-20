package com.atguigu.elm.service;

import com.atguigu.elm.pojo.Food;

import java.util.List;

public interface FoodService {
    List<Food> listFoodByBusinessId(Integer businessId);
    Food getFoodById(Integer foodId) throws Exception;
    int saveFood(Food food) throws Exception;
    int updateFood(Food food) throws Exception;
    int removeFood(Integer foodId) throws Exception;
}
