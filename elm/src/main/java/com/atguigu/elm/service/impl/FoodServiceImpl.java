package com.atguigu.elm.service.impl;

import com.atguigu.elm.dao.FoodDao;
import com.atguigu.elm.dao.impl.FoodDaoImpl;
import com.atguigu.elm.pojo.Food;
import com.atguigu.elm.service.FoodService;
import com.atguigu.elm.util.DBUtil;

import java.util.ArrayList;
import java.util.List;

public class FoodServiceImpl implements FoodService {
    @Override
    public List<Food> listFoodByBusinessId(Integer businessId) {
        List<Food> list = new ArrayList<>();
        FoodDao dao = new FoodDaoImpl();
        try {
            DBUtil.getConnection();
            list = dao.listFoodByBusinessId(businessId);
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return list;
    }

    @Override
    public Food getFoodById(Integer foodId) throws Exception {
        FoodDao dao = new FoodDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.getFoodById(foodId);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int saveFood(Food food) throws Exception {
        FoodDao dao = new FoodDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.saveFood(food);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int updateFood(Food food) throws Exception {
        FoodDao dao = new FoodDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.updateFood(food);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int removeFood(Integer foodId) throws Exception {
        FoodDao dao = new FoodDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.removeFood(foodId);
        } finally {
            DBUtil.close();
        }
    }
}