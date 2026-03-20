package com.atguigu.elm.service.impl;

import com.atguigu.elm.dao.AdminDao;
import com.atguigu.elm.dao.impl.AdminDaoImpl;
import com.atguigu.elm.pojo.Admin;
import com.atguigu.elm.service.AdminService;

public class AdminServiceImpl implements AdminService {
    private AdminDao dao = new AdminDaoImpl();

    @Override
    public Admin getAdminByNameByPass(String adminName, String password) throws Exception {
        return dao.getAdminByNameByPass(adminName, password);
    }
}
