package com.atguigu.elm.controller;

import com.atguigu.elm.pojo.Admin;
import com.atguigu.elm.service.AdminService;
import com.atguigu.elm.service.impl.AdminServiceImpl;
import jakarta.servlet.http.HttpServletRequest;

public class AdminController {
    private AdminService service = new AdminServiceImpl();

    public Object login(HttpServletRequest request) throws Exception {
        String adminName = request.getParameter("adminName");
        String password = request.getParameter("password");
        Admin admin = service.getAdminByNameByPass(adminName, password);
        return admin;
    }
}
