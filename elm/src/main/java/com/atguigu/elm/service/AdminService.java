package com.atguigu.elm.service;

import com.atguigu.elm.pojo.Admin;

public interface AdminService {
    Admin getAdminByNameByPass(String adminName, String password) throws Exception;
}
