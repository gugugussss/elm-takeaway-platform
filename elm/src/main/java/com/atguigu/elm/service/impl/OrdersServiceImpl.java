package com.atguigu.elm.service.impl;

import com.atguigu.elm.dao.CartDao;
import com.atguigu.elm.dao.OrderDetailetDao;
import com.atguigu.elm.dao.OrdersDao;
import com.atguigu.elm.dao.impl.CartDaoImpl;
import com.atguigu.elm.dao.impl.OrderDetailetDaoImpl;
import com.atguigu.elm.dao.impl.OrdersDaoImpl;
import com.atguigu.elm.pojo.Cart;
import com.atguigu.elm.pojo.OrderDetailet;
import com.atguigu.elm.pojo.Orders;
import com.atguigu.elm.service.OrdersService;
import com.atguigu.elm.util.DBUtil;

import java.util.ArrayList;
import java.util.List;

public class OrdersServiceImpl implements OrdersService {
    @Override
    public int createOrders(String userId, Integer businessId, Integer daId, Double orderTotal)
    {
        int orderId ;

        CartDao cartDao = new CartDaoImpl();
        OrdersDao ordersDao = new OrdersDaoImpl();
        OrderDetailetDao orderDetailetDao = new OrderDetailetDaoImpl();

        try {
            DBUtil.beginTransaction(); //开启一个事务

            //1、查询当前用户购物车中当前商家的所有食品（目的是放入订单明细中）
            Cart cart = new Cart();
            cart.setUserId(userId);
            cart.setBusinessId(businessId);
            List<Cart> cartList = cartDao.listCart(cart);

            //2、创建订单，并获取订单编号
            Orders orders = new Orders();
            orders.setUserId(userId);
            orders.setBusinessId(businessId);
            orders.setDaId(daId);
            orders.setOrderTotal(orderTotal);
            orderId = ordersDao.saveOrders(orders);

            //3、向订单明细表中批量添加明细数据
            List<OrderDetailet> orderDetailetList = new ArrayList<>();
            for(Cart c : cartList) {
                OrderDetailet od = new OrderDetailet();
                od.setOrderId(orderId);
                od.setFoodId(c.getFoodId());
                od.setQuantity(c.getQuantity());
                orderDetailetList.add(od);
            }
            orderDetailetDao.saveOrderDetailetBatch(orderDetailetList);

            //4、清空购物车（条件：当前用户、当前商家）
            cartDao.removeCart(cart);

            DBUtil.commitTransaction(); //提交一个事务
        }catch (Exception e) {
            orderId = 0;
            try {
                DBUtil.rollbackTransaction(); //回滚一个事务
            } catch (Exception e1) {
                e1.printStackTrace();
            }
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return orderId;
    }

    @Override
    public Orders getOrdersById(Integer orderId) {
        Orders orders = null;

        OrdersDao ordersDao = new OrdersDaoImpl();
        OrderDetailetDao orderDetailetDao = new OrderDetailetDaoImpl();

        try {
            DBUtil.getConnection();

            //1、根据订单ID查询订单信息（多对一：商家）
            orders = ordersDao.getOrdersById(orderId);

            //2、根据订单ID查询订单明细信息
            List<OrderDetailet> list = orderDetailetDao.listOrderDetailetByOrderId(orderId);
            orders.setList(list);

        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return orders;
    }

    @Override
    public List<Orders> listOrdersByUserId(String userId){
        List<Orders> list = new ArrayList<>();

        OrdersDao ordersDao = new OrdersDaoImpl();
        OrderDetailetDao orderDetailetDao = new OrderDetailetDaoImpl();

        try {
            DBUtil.getConnection();

            //1、根据用户ID查询订单信息（多对一：商家）
            list = ordersDao.listOrdersByUserId(userId);

            //2、查询多个订单的订单明细信息
            for(Orders o : list) {
                List<OrderDetailet> odList =
                        orderDetailetDao.listOrderDetailetByOrderId(o.getOrderId());
                o.setList(odList);
            }

        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return list;
    }
    public int OrderPaymentById(Integer orderId) {
        OrdersDao ordersDao = new OrdersDaoImpl();

        try {
            DBUtil.getConnection();
            // 仅允许 0(待支付) -> 1(已支付)
            if (ordersDao.updateOrderState(orderId, 0, 1) == 1) {
                return 1;
            }
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return 0;
    }

    @Override
    public int cancelOrder(Integer orderId) {
        OrdersDao ordersDao = new OrdersDaoImpl();
        try {
            DBUtil.getConnection();
            // 仅允许 0(待支付) -> 2(已取消)
            return ordersDao.updateOrderState(orderId, 0, 2);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return 0;
    }

    @Override
    public int completeOrder(Integer orderId) {
        OrdersDao ordersDao = new OrdersDaoImpl();
        try {
            DBUtil.getConnection();
            // 仅允许 1(已支付) -> 3(已完成)
            return ordersDao.updateOrderState(orderId, 1, 3);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return 0;
    }
}