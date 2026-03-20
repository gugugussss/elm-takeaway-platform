package com.atguigu.elm.service;

import com.atguigu.elm.pojo.User;

public interface UserService {
    public User getUserByIdByPass(String userId,String password);
    public int getUserById(String userId);
    public int saveUser(User user);
}
