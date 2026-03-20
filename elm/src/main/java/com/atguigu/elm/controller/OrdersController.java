package com.atguigu.elm.controller;

import com.atguigu.elm.service.OrdersService;
import com.atguigu.elm.service.impl.OrdersServiceImpl;
import jakarta.servlet.http.HttpServletRequest;
import com.atguigu.elm.pojo.Orders;

import java.util.List;

public class OrdersController {
    public Object createOrders(HttpServletRequest request) throws Exception{
        String userId = request.getParameter("userId");
        Integer businessId = Integer.valueOf(request.getParameter("businessId"));
        Integer daId = Integer.valueOf(request.getParameter("daId"));
        Double orderTotal = Double.valueOf(request.getParameter("orderTotal"));
        OrdersService service = new OrdersServiceImpl();
        int orderId = service.createOrders(userId, businessId, daId, orderTotal);
        return orderId;
    }

    public Object getOrdersById(HttpServletRequest request) throws Exception{
        Integer orderId = Integer.valueOf(request.getParameter("orderId"));
        OrdersService service = new OrdersServiceImpl();
        Orders orders = service.getOrdersById(orderId);
        return orders;
    }

    public Object listOrdersByUserId(HttpServletRequest request) throws Exception{
        String userId = request.getParameter("userId");
        OrdersService service = new OrdersServiceImpl();
        List<Orders> list = service.listOrdersByUserId(userId);
        return list;
    }
    public int OrderPaymentById(HttpServletRequest request) throws Exception{
        Integer orderId = Integer.valueOf(request.getParameter("orderId"));
        OrdersService service = new OrdersServiceImpl();
        int  orders = service.OrderPaymentById(orderId);
        return orders;
    }

    /**
     * 取消订单：0(待支付) -> 2(已取消)
     */
    public int cancelOrder(HttpServletRequest request) throws Exception {
        Integer orderId = Integer.valueOf(request.getParameter("orderId"));
        OrdersService service = new OrdersServiceImpl();
        return service.cancelOrder(orderId);
    }

    /**
     * 完成订单：1(已支付) -> 3(已完成)
     */
    public int completeOrder(HttpServletRequest request) throws Exception {
        Integer orderId = Integer.valueOf(request.getParameter("orderId"));
        OrdersService service = new OrdersServiceImpl();
        return service.completeOrder(orderId);
    }
}
