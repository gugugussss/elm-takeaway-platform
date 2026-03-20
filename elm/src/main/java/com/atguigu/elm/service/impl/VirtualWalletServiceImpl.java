package com.atguigu.elm.service.impl;

import com.atguigu.elm.dao.OrdersDao;
import com.atguigu.elm.dao.VirtualWalletDao;
import com.atguigu.elm.dao.impl.OrdersDaoImpl;
import com.atguigu.elm.dao.impl.VirtualWalletDaoImpl;
import com.atguigu.elm.pojo.Orders;
import com.atguigu.elm.pojo.VirtualWallet;
import com.atguigu.elm.service.VirtualWalletService;
import com.atguigu.elm.util.DBUtil;

import java.math.BigDecimal;
import java.math.RoundingMode;

public class VirtualWalletServiceImpl implements VirtualWalletService {
    @Override
    public BigDecimal getBalance(String userId) {
        BigDecimal balance = BigDecimal.ZERO;
        VirtualWalletDao dao = new VirtualWalletDaoImpl();
        try {
            DBUtil.getConnection();
            VirtualWallet wallet = dao.getByUserId(userId);
            if (wallet != null) {
                balance = wallet.getBalance();
            } else {
                VirtualWallet newWallet = new VirtualWallet();
                newWallet.setUserId(userId);
                newWallet.setBalance(BigDecimal.ZERO);
                dao.insert(newWallet);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close();
        }
        return balance != null ? balance.setScale(2, RoundingMode.HALF_UP) : BigDecimal.ZERO;
    }

    @Override
    public int recharge(String userId, BigDecimal amount) {
        if (amount == null || amount.compareTo(BigDecimal.ZERO) <= 0) return 0;
        VirtualWalletDao dao = new VirtualWalletDaoImpl();
        try {
            DBUtil.getConnection();
            VirtualWallet wallet = dao.getByUserId(userId);
            BigDecimal newBalance;
            if (wallet == null) {
                wallet = new VirtualWallet();
                wallet.setUserId(userId);
                wallet.setBalance(amount);
                return dao.insert(wallet);
            } else {
                newBalance = (wallet.getBalance() != null ? wallet.getBalance() : BigDecimal.ZERO).add(amount);
                return dao.updateBalance(userId, newBalance);
            }
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int payOrder(String userId, Integer orderId) {
        OrdersDao ordersDao = new OrdersDaoImpl();
        VirtualWalletDao walletDao = new VirtualWalletDaoImpl();
        try {
            DBUtil.beginTransaction();

            Orders orders = ordersDao.getOrdersById(orderId);
            if (orders == null) return -2;  // 订单不存在
            String orderUserId = orders.getUserId();
            if (orderUserId == null || !orderUserId.trim().equals(userId.trim())) return -3;  // 订单不属于当前用户
            if (orders.getOrderState() != 0) return -4;  // 订单已支付或已取消

            Double total = orders.getOrderTotal();
            if (total == null || total <= 0) return -6;  // 订单金额异常
            // 避免 Double 转 BigDecimal 精度问题
            BigDecimal orderTotal = new BigDecimal(Double.toString(total));

            VirtualWallet wallet = walletDao.getByUserId(userId);
            if (wallet == null) return -5;  // 钱包不存在
            BigDecimal balance = wallet.getBalance() != null ? wallet.getBalance() : BigDecimal.ZERO;
            balance = balance.setScale(2, RoundingMode.HALF_UP);
            orderTotal = orderTotal.setScale(2, RoundingMode.HALF_UP);
            if (balance.compareTo(orderTotal) < 0) return -1;

            BigDecimal newBalance = balance.subtract(orderTotal).setScale(2, RoundingMode.HALF_UP);
            int u1 = walletDao.updateBalance(userId, newBalance);
            // 使用简单更新（与支付宝/微信一致），已事前校验订单状态为待支付
            int u2 = ordersDao.updateOrderStateToPaid(orderId);
            if (u1 <= 0) {
                DBUtil.rollbackTransaction();
                return -7;  // 钱包扣款失败
            }
            if (u2 <= 0) {
                DBUtil.rollbackTransaction();
                return -8;  // 订单不存在或更新失败
            }
            DBUtil.commitTransaction();
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
            try { DBUtil.rollbackTransaction(); } catch (Exception ex) { }
            return 0;
        } finally {
            DBUtil.close();
        }
    }
}
