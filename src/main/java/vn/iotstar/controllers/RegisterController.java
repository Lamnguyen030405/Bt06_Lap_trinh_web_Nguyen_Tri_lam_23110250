package vn.iotstar.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
import vn.iotstar.entities.UserEntity;
import vn.iotstar.services.IUserService;

@Controller
@RequestMapping("/register")
public class RegisterController {

    @Autowired
    private IUserService userService;

    @GetMapping
    public String showRegisterPage() {
        return "register"; // tương ứng /views/register.jsp
    }

    @PostMapping
    public String register(
            @RequestParam("email") String email,
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            ModelMap model,
            HttpSession session) {

        if (email.isEmpty() || username.isEmpty() || password.isEmpty()) {
            model.addAttribute("alert", "Vui lòng điền đầy đủ thông tin!");
            return "register";
        }

        // xử lý tạo người dùng mới
        UserEntity user = new UserEntity();
        user.setEmail(email);
        user.setUsername(username);
        user.setPassword(password);

        try {
            userService.save(user);
            session.setAttribute("register_email", email);
            return "redirect:/verify";
        } catch (Exception e) {
            model.addAttribute("alert", "Email đã được sử dụng.");
            return "register";
        }
    }
}
