package com.library.controller;

import com.library.pojo.User;
import com.library.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    // 登录页面
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // 登录处理
    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                       @RequestParam("password") String password,
                       Model model,
                       HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            return "redirect:/book/list";
        } else {
            model.addAttribute("error", "用户名或密码错误");
            return "login";
        }
    }

    // 注册页面
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // 注册处理
    @PostMapping("/register")
    public String register(User user, Model model) {
        int result = userService.register(user);
        if (result > 0) {
            return "redirect:/user/login";
        } else if (result == -1) {
            model.addAttribute("error", "用户名已存在");
            return "register";
        } else {
            model.addAttribute("error", "注册失败，请重试");
            return "register";
        }
    }

    // 个人中心
    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user != null) {
            model.addAttribute("user", user);
            return "profile";
        } else {
            return "redirect:/user/login";
        }
    }

    // 更新个人信息
    @PostMapping("/update")
    public String update(User user, HttpSession session, Model model) {
        User currentUser = (User) session.getAttribute("user");
        if (currentUser != null) {
            user.setId(currentUser.getId());
            int result = userService.updateUser(user);
            if (result > 0) {
                // 更新session中的用户信息
                session.setAttribute("user", userService.getUserById(currentUser.getId()));
                model.addAttribute("success", "信息更新成功");
            } else {
                model.addAttribute("error", "信息更新失败，请重试");
            }
            return "profile";
        } else {
            return "redirect:/user/login";
        }
    }

    // 退出登录?
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/login";
    }
}
