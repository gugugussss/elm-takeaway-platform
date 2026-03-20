package com.atguigu.elm.controller;

import com.atguigu.elm.service.VirtualWalletService;
import com.atguigu.elm.service.impl.VirtualWalletServiceImpl;
import jakarta.servlet.http.HttpServletRequest;

import java.math.BigDecimal;

public class VirtualWalletController {
    public Object getBalance(HttpServletRequest request) {
        String userId = request.getParameter("userId");
        if (userId == null || userId.trim().isEmpty()) return 0;
        VirtualWalletService service = new VirtualWalletServiceImpl();
        return service.getBalance(userId).doubleValue();
    }

    public Object recharge(HttpServletRequest request) {
        String userId = request.getParameter("userId");
        String amountStr = request.getParameter("amount");
        if (userId == null || userId.trim().isEmpty()) return "用户未登录或userId为空";
        if (amountStr == null || amountStr.trim().isEmpty()) return "充值金额不能为空";
        try {
            BigDecimal amount = new BigDecimal(amountStr.trim());
            if (amount.compareTo(BigDecimal.ZERO) <= 0) return "充值金额必须大于0";
            if (amount.compareTo(new BigDecimal("100000")) > 0) return "单次充值不能超过100000元";
            VirtualWalletService service = new VirtualWalletServiceImpl();
            int ret = service.recharge(userId.trim(), amount);
            return ret > 0 ? 1 : "数据库操作失败";
        } catch (NumberFormatException e) {
            return "充值金额格式不正确";
        } catch (Exception e) {
            e.printStackTrace();
            return "充值异常：" + e.getMessage();
        }
    }

    public Object payOrder(HttpServletRequest request) {
        String userId = request.getParameter("userId");
        String orderIdStr = request.getParameter("orderId");
        if (userId == null || userId.trim().isEmpty()) return "用户未登录或userId为空";
        if (orderIdStr == null || orderIdStr.trim().isEmpty()) return "订单ID不能为空";
        try {
            Integer orderId = Integer.valueOf(orderIdStr.trim());
            VirtualWalletService service = new VirtualWalletServiceImpl();
            int ret = service.payOrder(userId.trim(), orderId);
            if (ret == 1) return 1;
            if (ret == -1) return -1;
            if (ret == -2) return "订单不存在";
            if (ret == -3) return "订单不属于当前用户";
            if (ret == -4) return "订单已支付或已取消，请刷新后重试";
            if (ret == -5) return "钱包不存在，请先去我的钱包开通";
            if (ret == -6) return "订单金额异常";
            if (ret == -7) return "钱包扣款失败";
            if (ret == -8) return "订单状态更新失败，请刷新订单后重试";
            return "支付失败，请稍后重试";
        } catch (NumberFormatException e) {
            return "订单ID格式不正确";
        } catch (Exception e) {
            e.printStackTrace();
            return "支付异常：" + e.getMessage();
        }
    }
}
