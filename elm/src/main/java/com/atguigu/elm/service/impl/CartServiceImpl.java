package com.atguigu.elm.service.impl;

import com.atguigu.elm.dao.CartDao;
import com.atguigu.elm.dao.impl.CartDaoImpl;
import com.atguigu.elm.pojo.Cart;
import com.atguigu.elm.service.CartService;
import com.atguigu.elm.util.DBUtil;

import java.util.ArrayList;
import java.util.List;

public class CartServiceImpl implements CartService {
    @Override
    public int saveCart(Cart cart) {
        int result = 0;
        CartDao dao = new CartDaoImpl();
        try {
            DBUtil.getConnection();
            // 若已存在则数量+1，避免重复插入
            Cart query = new Cart();
            query.setUserId(cart.getUserId());
            query.setBusinessId(cart.getBusinessId());
            List<Cart> list = dao.listCart(query);
            for (Cart c : list) {
                if (c.getFoodId() != null && c.getFoodId().equals(cart.getFoodId())) {
                    cart.setQuantity(c.getQuantity() + 1);
                    result = dao.updateCart(cart);
                    return result;
                }
            }
            result = dao.saveCart(cart);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return result;
    }

    @Override
    public int updateCart(Cart cart) {
        int result = 0;
        CartDao dao = new CartDaoImpl();
        try {
            DBUtil.getConnection();
            result = dao.updateCart(cart);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return result;
    }

    @Override
    public int removeCart(Cart cart) {
        int result = 0;
        CartDao dao = new CartDaoImpl();
        try {
            DBUtil.getConnection();
            result = dao.removeCart(cart);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return result;
    }

    @Override
    public List<Cart> listCart(Cart cart) {
        List<Cart> list = new ArrayList();
        CartDao dao = new CartDaoImpl();
        try {
            DBUtil.getConnection();
            list = dao.listCart(cart);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return list;
    }
}
